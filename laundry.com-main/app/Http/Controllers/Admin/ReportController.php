<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Transaction;
use Carbon\Carbon;
use DateTime;
use Illuminate\Contracts\View\View;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Response;
use PDF;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;

class ReportController extends Controller
{
    /**
     * Show report page
     *
     * @return \Illuminate\Contracts\View\View
     */
    public function index(): View
    {
        $user = Auth::user();
        $years = Transaction::selectRaw('YEAR(created_at) as Tahun')->distinct()->get();
        // $months = Transaction::selectRaw('MONTH(created_at) as Bulan')->distinct()->get();

        return view('admin.report', compact('user', 'years'));
    }

    public function chartData(Request $request): JsonResponse
    {
        $year = $request->input('year', Carbon::now()->year);

        // Ambil total transaksi per bulan di tahun tertentu
        $monthlyTotals = Transaction::selectRaw('MONTH(created_at) as month, SUM(total) as total')
            ->whereYear('created_at', $year)
            ->groupByRaw('MONTH(created_at)')
            ->orderByRaw('MONTH(created_at)')
            ->get();

        $data = array_fill(1, 12, 0); // inisialisasi 12 bulan

        foreach ($monthlyTotals as $row) {
            $data[$row->month] = (float) $row->total;
        }

        return response()->json([
            'labels' => [
                'Jan',
                'Feb',
                'Mar',
                'Apr',
                'Mei',
                'Jun',
                'Jul',
                'Agu',
                'Sep',
                'Okt',
                'Nov',
                'Des'
            ],
            'data' => array_values($data),
            'year' => $year
        ]);
    }

    /**
     * Print report as pdf
     *
     * @param  \Illuminate\Http\Request $request
     * @return \Illuminate\Http\Response
     */
    // public function print(Request $request): Response
    // {
    //     $yearInput = $request->input('year');
    //     $monthInput = $request->input('month');
    //     $dateInput = $request->input('date'); // tanggal harian optional

    //     if ($dateInput) {
    //         // Jika tanggal spesifik diisi, filter berdasarkan tanggal tersebut (YYYY-MM-DD)
    //         $date = Carbon::parse($dateInput)->format('Y-m-d');

    //         $revenue = Transaction::whereDate('created_at', $date)->sum('total');
    //         $transactionsCount = Transaction::whereDate('created_at', $date)->count();

    //         $reportTitle = "Laporan Keuangan Harian: " . Carbon::parse($date)->translatedFormat('d F Y');
    //     } else {
    //         // Jika tidak ada tanggal, pakai bulan dan tahun
    //         $dateObj = DateTime::createFromFormat('!m', $monthInput);
    //         if (!$dateObj) {
    //             abort(500, 'Bulan tidak valid');
    //         }
    //         $monthName = $dateObj->format('F');

    //         $revenue = Transaction::whereYear('created_at', $yearInput)
    //             ->whereMonth('created_at', $monthInput)
    //             ->sum('total');

    //         $transactionsCount = Transaction::whereYear('created_at', $yearInput)
    //             ->whereMonth('created_at', $monthInput)
    //             ->count();

    //         $reportTitle = "Laporan Keuangan Bulanan: $monthName $yearInput";
    //     }

    //     $pdf = PDF::loadView(
    //         'admin.report_pdf',
    //         compact(
    //             'revenue',
    //             'transactionsCount',
    //             'reportTitle',
    //             'yearInput',
    //             'monthInput',
    //             'dateInput',
    //         )
    //     );

    //     return $pdf->stream();
    // }

    public function print(Request $request)
    {
        $yearInput = $request->input('year');
        $monthInput = $request->input('month');
        $dateInput = $request->input('date');
        $action = $request->input('action');

        // Validasi minimal input tanggal atau bulan & tahun
        if (!$dateInput && (!$monthInput || !$yearInput)) {
            return back()->with('error', 'Silakan pilih tanggal atau bulan dan tahun terlebih dahulu');
        }

        // Ambil data transaksi berdasarkan input
        if ($dateInput) {
            $date = Carbon::parse($dateInput)->format('Y-m-d');

            $transactions = Transaction::with([
                'transaction_details.price_list.item',
                'transaction_details.price_list.category',
                'transaction_details.price_list.service',
                'status',
                'service_type'
            ])->whereDate('created_at', $date)->get();

            $reportTitle = "Laporan Harian: " . Carbon::parse($date)->translatedFormat('d F Y');
        } else {
            $transactions = Transaction::with([
                'transaction_details.price_list.item',
                'transaction_details.price_list.category',
                'transaction_details.price_list.service',
                'status',
                'service_type'
            ])->whereYear('created_at', $yearInput)
                ->whereMonth('created_at', $monthInput)
                ->get();

            $monthName = Carbon::create()->month($monthInput)->translatedFormat('F');
            $reportTitle = "Laporan Bulanan: $monthName $yearInput";
        }

        $revenue = $transactions->sum('total');
        $transactionsCount = $transactions->count();

        // Export ke PDF
        if ($action === 'pdf') {
            $pdf = PDF::loadView('admin.report_pdf', compact(
                'transactions',
                'revenue',
                'transactionsCount',
                'reportTitle',
                'yearInput',
                'monthInput',
                'dateInput'
            ));

            return $pdf->stream('laporan_keuangan.pdf');
        }

        // Export ke Excel
        if ($action === 'excel') {
            $spreadsheet = new Spreadsheet();
            $sheet = $spreadsheet->getActiveSheet();

            // Header 
            $sheet->setCellValue('A1', 'ID Transaksi');
            $sheet->setCellValue('B1', 'Tanggal');
            $sheet->setCellValue('C1', 'Total');
            $sheet->setCellValue('D1', 'Detail (Item x Qty = Subtotal)');

            $row = 2;
            foreach ($transactions as $trx) {
                $sheet->setCellValue("A$row", $trx->id);
                $sheet->setCellValue("B$row", $trx->created_at->format('Y-m-d'));
                $sheet->setCellValue("C$row", $trx->total);

                $details = $trx->transaction_details->map(function ($d) {
                    $item = $d->price_list->item->name ?? 'Item';
                    $category = $d->price_list->category->name ?? 'Kategori';
                    $service = $d->price_list->service->name ?? 'Layanan';

                    return "$item ($category/$service) x {$d->quantity} = {$d->sub_total}";
                })->implode(', ');

                $sheet->setCellValue("D$row", $details);
                $row++;
            }

            $filename = 'laporan_keuangan.xlsx';
            $writer = new Xlsx($spreadsheet);
            $temp_file = tempnam(sys_get_temp_dir(), $filename);
            $writer->save($temp_file);

            return Response::download($temp_file, $filename)->deleteFileAfterSend(true);
        }

        return back()->with('error', 'Format laporan tidak valid');
    }


    /**
     * Get month by year report
     *
     * @param  \Illuminate\Http\Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function getMonth(Request $request): JsonResponse
    {
        $year = $request->input('year', now()->year);
        $month = Transaction::whereYear('created_at', $year)
            ->selectRaw('MONTH(created_at) as Bulan')
            ->distinct()
            ->get();

        return response()->json($month);
    }
}
