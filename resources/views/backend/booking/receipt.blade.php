@extends('backend.master')
@section('title', 'Receipt_' . $booking->id)
@section('content')

    <div class="card p-3">
        <!-- Main content -->
        <div class="receipt-container mt-0 mx-auto" id="printable-section"
            style="max-width: {{ $maxWidth }}; margin-top:0px !important; font-size: 12px; font-family: 'Courier New', Courier, monospace;">
            <div class="text-center">
                {{-- @if (readConfig('is_show_logo_invoice'))
                    <img src="{{ assetImage(readconfig('site_logo')) }}" height="30" width="70" alt="Logo">
                @endif --}}
                @if (readConfig('is_show_site_invoice'))
                    <h3 style="margin-top: 0px !important;">{{ readConfig('site_name') }}</h3>
                @endif
                @if (readConfig('is_show_address_invoice'))
                    {{ readConfig('contact_address') }}<br>
                @endif
                @if (readConfig('is_show_phone_invoice'))
                    {{ readConfig('contact_phone') }}<br>
                @endif
                @if (readConfig('is_show_email_invoice'))
                    {{ readConfig('contact_email') }}<br>
                @endif
            </div>
            <p style="margin: 0px; margin-top: 3px !important;"> {{ 'User: ' . auth()->user()->name }}<br></p>

            {{-- {{ 'Table: #' . $booking->board->name }}<br> --}}
            <hr>
            <div class="row   mx-auto">
                <div class="text-left">
                    @if (readConfig('is_show_customer_invoice'))
                        <address>
                            Name: {{ $booking->customer->name ?? 'N/A' }}<br>
                            {{-- Address: {{ $booking->customer->address ?? 'N/A' }}<br>
                            Phone: {{ $booking->customer->phone ?? 'N/A' }} --}}
                        </address>
                    @endif
                </div>

                <div class="text-left">

                    <address>
                        Date: {{ date('d-M-Y') }}<br>
                        Start Time: {{ $booking->start_time->format('h:i:s A') }}<br>
                        End Time: {{ $booking->end_time->format('h:i:s A') }}<br>
                        Hours: {{ $booking->total_hours }}
                    </address>

                </div>
            </div>
            <hr>
            <table style="width: 100%;">
                <thead>
                    <tr>
                        <th style="text-align: left;">Board</th>
                        <th style="text-align: right;">Price</th>
                        @if ($booking->category == 'hourly')
                            <th style="text-align: right;"></th>
                            <th style="text-align: right;">Hours</th>
                        @else
                            <th style="text-align: center;">Type</th>
                        @endif
                        <th style="text-align: right;">Total {{ currency()->symbol }}</th>
                    </tr>
                </thead>
                <tbody>

                    <tr>
                        <td>{{ $booking->board->name }}</td>
                        <td class="text-right"> {{ ceil($booking->price) }} </td>
                        @if ($booking->category == 'hourly')
                            <td class="text-right">*</td>
                            <td class="text-right">{{ $booking->total_hours }}</td>
                        @elseif ($booking->category == 'per_game')
                            <td class="text-right">Per Game</td>
                        @elseif ($booking->category == 'half_hour')
                            <td class="text-right">Half Hour</td>
                        @endif
                        <td class="text-right">{{ $booking->total_amount }}</td>
                    </tr>

                </tbody>
            </table>
            <hr>
            <div class="summary">
                <table style="width: 100%;">

                    <tr>
                        <td><strong>Total:</strong></td>
                        <td class="text-right"><strong>{{ number_format($booking->total_amount, 2) }}</strong></td>
                    </tr>

                </table>
            </div>
            <hr>
            <div class="text-center">
                <p class="text-muted" style="font-size: 7px;">
                    @if (readConfig('is_show_note_invoice'))
                        {{ readConfig('note_to_customer_invoice') }}
                    @endif
                </p>
            </div>
        </div>

        <!-- Print Button -->
        <div class="text-center mt-3 no-print pb-3">
            <button type="button" onclick="printReceipt('{{ route('backend.admin.booking.pos') }}')"
                class="btn bg-primary text-white"><i class="fas fa-print"></i>
                Print</button>
        </div>
    </div>
@endsection

@push('style')
    <style>
        .receipt-container {
            border: 1px dotted #000;
            padding: 8px;
            padding-top: 0px !important;
        }

        hr {
            border: none;
            border-top: 1px dashed #000;
            margin: 5px 0;
        }

        table {
            width: 100%;

        }

        td,
        th {
            padding: 2px 0;
        }

        .text-right {
            text-align: right;
        }

        @media print {
            @page {
                /* margin-top: 5px !important; */
                margin-left: 0px !important;
                padding-left: 0px !important;
            }

            footer {
                display: none !important;
            }
        }
    </style>
@endpush

@push('script')
    <script>
        // printAndRedirect();

        // function printAndRedirect() {
        //     printReceipt();

        // }

        function printReceipt(redirectUrl) {
            let printContent = document.getElementById("printable-section").innerHTML;
            let WinPrint = window.open("", "Print-Window", "width=900,height=500");
            WinPrint.document.open();
            WinPrint.document.write(`
        <html>
            <head>
                <title>Receipt</title>
                <style>

                   html,body {
                    margin: 0 !important;
                    padding: 0 3px !important;
                    font-family: monospace;
                    font-size: 8px;
                    height: 100% !important;
                    }
                    h3 {
                    text-align: center;
                    margin-top:0;
                     }
                    .text-center{
                    text-align: center;
                    }
                     .receipt-container {
            border: 1px dotted #000;
            padding: 8px;
            padding-top: 0px !important;
        }

        hr {
            border: none;
            border-top: 1px dashed #000;
            margin: 5px 0;
        }

        table {
            width: 100%;
            font-size: 8px;
        }

        td,
        th {
            padding: 2px 0;
        }

        .text-right {
            text-align: right;
        }

            @page {
                  margin: 0mm 0mm 0mm 0mm !important;
        padding: 0mm !important;
            }

            footer {
                display: none !important;
            }
                body, html {
        margin: 0px !important;
        padding: 0px !important;
        height: 100% !important;
    }

    .receipt-container {
        margin: 0px !important;
        padding: 2px 5px !important;
        padding-top: 0px !important;
        border: none !important;
    }

                </style>
            </head>
            <body onload="window.print(); window.close();">
                ${printContent}
            </body>
        </html>
    `);
            WinPrint.document.close();
            // Redirect after printing
            setTimeout(function() {
                window.location.href = redirectUrl;
            }, 500);
        }
    </script>
@endpush
