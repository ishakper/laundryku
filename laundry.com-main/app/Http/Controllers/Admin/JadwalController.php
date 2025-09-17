<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Schedule;
use App\Models\User;
use App\Models\Item;
use App\Models\Category;
use App\Models\Service;
use App\Models\ServiceType;
use App\Models\PriceList;
use App\Models\UserVoucher;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Models\Transaction;
use App\Models\TransactionDetail;
use Carbon\Carbon;

class JadwalController extends Controller
{
    public function index()
    {
        // pastikan admin
        $user = Auth::user();
        if (!$user) {
            abort(403);
        }

        $items = Item::all();
        $categories = Category::all();
        $services = Service::all();
        $serviceTypes = ServiceType::all();

        // ambil semua schedule dengan user
        $schedules = Schedule::with('user')
            ->orderBy('type', 'ASC')
            ->orderBy('start_date', 'DESC')
            ->get();

        // hitung total per tipe
        $totals = [
            'daily'   => $schedules->where('type', 'daily')->count(),
            'weekly'  => $schedules->where('type', 'weekly')->count(),
            'monthly' => $schedules->where('type', 'monthly')->count(),
            'custom'  => $schedules->where('type', 'custom')->count(),
        ];

        return view('admin.jadwal', compact('schedules', 'totals', 'user', 'items', 'categories', 'services', 'serviceTypes'));
    }



    public function getPrice(Request $request)
    {
        $itemId = $request->item_id;
        $serviceId = $request->service_id;
        $categoryId = $request->category_id;

        $priceRecord = PriceList::where('item_id', $itemId)
            ->where('service_id', $serviceId)
            ->where('category_id', $categoryId)
            ->first();

        $price = $priceRecord ? $priceRecord->price : 0;

        return response()->json(['price' => $price]);
    }



    public function updateJadwal(Request $request, $id)
    {
        // Validasi input
        $request->validate([
            'type'            => 'required|in:daily,weekly,monthly,custom',
            'start_date'      => 'required|date',
            'end_date'        => 'nullable|date|after_or_equal:start_date',
            'time'            => 'required',
            'pickup_option'   => 'required|in:none,wa,app',
            'order_details'   => 'required|array|min:1',
            'order_details.*.item_id' => 'required|exists:items,id',
            'order_details.*.service_id' => 'required|exists:services,id',
            'order_details.*.category_id' => 'required|exists:categories,id',
            'order_details.*.quantity' => 'required|integer|min:1',
            'order_details.*.subtotal' => 'required|numeric|min:0',
            'service_type_id' => 'required|exists:service_types,id',
            'voucher_id'      => 'nullable|exists:vouchers,id',
            'rules'           => 'nullable|array',
        ]);

        // Ambil jadwal lama
        $schedule = Schedule::findOrFail($id);

        // Siapkan order details baru dan hitung grand total
        $orderDetails = [];
        $grandTotal = 0;

        $serviceType = ServiceType::findOrFail($request->service_type_id);
        $price = $serviceType->cost;

        foreach ($request->order_details as $detail) {
            $item     = Item::findOrFail($detail['item_id']);
            $service  = Service::findOrFail($detail['service_id']);
            $category = Category::findOrFail($detail['category_id']);

            $qty      = (int) $detail['quantity'];
            $amount   = (int) $detail['subtotal'] / $qty;
            $subtotal = $amount * $qty;
            $total    = $subtotal + $price;

            $grandTotal += $total;

            $orderDetails[] = [
                'item_id'       => $item->id,
                'item_name'     => $item->name,
                'service_id'    => $service->id,
                'service_name'  => $service->name,
                'category_id'   => $category->id,
                'category_name' => $category->name,
                'quantity'      => $qty,
                'amount'        => $amount,
                'price'         => $price,
                'subtotal'      => $subtotal,
                'total'         => $total,
            ];
        }

        // Hitung diskon jika ada voucher
        $discount = 0;
        if ($request->voucher_id) {
            $voucher = UserVoucher::findOrFail($request->voucher_id);
            $discount = min(($grandTotal * $voucher->discount_percentage / 100), $voucher->max_discount);
        }

        $finalTotal = $grandTotal - $discount;

        // Buat rules baru, hapus data lama sepenuhnya
        $rules = [
            'weekly'  => $request->input('rules.weekly', []),
            'monthly' => $request->input('rules.monthly', []),
            'custom'  => $request->input('rules.custom', []),
        ];

        // Update jadwal
        $schedule->update([
            'type'            => $request->type,
            'start_date'      => $request->start_date,
            'end_date'        => $request->end_date,
            'time'            => $request->time,
            'pickup_option'   => $request->pickup_option,
            'order_details'   => $orderDetails,
            'rules'           => $rules, // overwrite semua rules lama
            'status'          => $request->status ?? 'active',
            'service_type_id' => $serviceType->id,
            'voucher_id'      => $request->voucher_id,
            'total_amount'    => $finalTotal,
        ]);

        return redirect()->back()->with('success', 'Jadwal berhasil diperbarui.');
    }




    public function hapusJadwal($id)
    {
        $schedule = Schedule::findOrFail($id);

        try {
            $schedule->delete();
            return redirect()->back()->with('success', 'Jadwal berhasil dihapus.');
        } catch (\Exception $e) {
            return redirect()->back()->with('error', 'Gagal menghapus jadwal: ' . $e->getMessage());
        }
    }





    public function prosesJadwal($id)
    {
        $schedule = Schedule::findOrFail($id);

        if (empty($schedule->order_details) || count($schedule->order_details) === 0) {
            return redirect()->back()->with('error', 'Jadwal ini tidak memiliki order detail.');
        }

        DB::beginTransaction();
        try {
            // Hitung total dari order_details
            $totalPrice = collect($schedule->order_details)->sum('subtotal');

            $adminId = 1; // admin default
            $memberId = $schedule->user_id;
            $serviceTypeId = $schedule->service_type_id ?? null;
            $serviceCost = $schedule->serviceType ? $schedule->serviceType->cost : 0;

            // Tambahkan service cost jika ada
            $totalPrice += $serviceCost;

            // Simpan transaksi
            $transaction = Transaction::create([
                'status_id'       => 1, // misal status baru
                'member_id'       => $memberId,
                'admin_id'        => $adminId,
                'discount'        => 0,
                'total'           => $totalPrice,
                'service_type_id' => $serviceTypeId,
                'service_cost'    => $serviceCost,
                'payment_amount'  => $totalPrice, // asumsi dibayar penuh otomatis
                'bukti_pembayaran' => null,
                'metodepembayaran' => 'transfer',
            ]);

            // Simpan detail transaksi
            foreach ($schedule->order_details as $detail) {
                $priceList = PriceList::where([
                    'item_id'     => $detail['item_id'],
                    'category_id' => $detail['category_id'],
                    'service_id'  => $detail['service_id'],
                ])->first();

                if (!$priceList) {
                    DB::rollBack();
                    return redirect()->back()->with('error', "PriceList tidak ditemukan untuk item_id {$detail['item_id']}");
                }

                TransactionDetail::create([
                    'transaction_id' => $transaction->id,
                    'price_list_id'  => $priceList->id,
                    'quantity'       => $detail['quantity'],
                    'price'          => $detail['price'],
                    'sub_total'      => $detail['subtotal'],
                ]);
            }

            // Update last_proccess
            $schedule->last_proccess = Carbon::today()->toDateString();
            $schedule->save();

            DB::commit();

            return redirect()->back()->with('success', "Jadwal berhasil diproses, transaksi #{$transaction->id} dibuat.");
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->with('error', "Gagal memproses jadwal: " . $e->getMessage());
        }
    }
}
