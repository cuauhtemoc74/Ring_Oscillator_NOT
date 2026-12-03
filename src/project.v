/*
 * Copyright (c) 2024 Cuauhtemoc Aguilera
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module Ring_Oscillator_NOT #(
    parameter integer N = 3
) (
    input  wire en,
    output wire RO_out
);

    // N debe ser impar y mayor o igual a 3
    (* keep = "true" *)
    wire [N-1:0] RO_w;

    // Primera etapa: NAND con habilitación
    (* keep = "true" *)
    nand u_nand_enable (
        RO_w[0],
        RO_w[N-1],
        en
    );

    // Etapas inversoras
    genvar k;

    generate
        for (k = 1; k < N; k = k + 1) begin : GEN_RING

            (* keep = "true" *)
            not u_inv (
                RO_w[k],
                RO_w[k-1]
            );

        end
    endgenerate

    // Salida
    assign RO_out = RO_w[N-1];

endmodule


module tt_um_Ring_Oscillator_NOT (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,

    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

    // Bidirectional IOs no utilizados
    assign uio_oe  = 8'b00000000;
    assign uio_out = 8'b00000000;

    // Oscilador de anillo
    Ring_Oscillator_NOT #(
        .N(3)
    ) RO_NOT_ins (
        .en(ui_in[0]),
        .RO_out(uo_out[0])
    );

    // Salidas no utilizadas
    assign uo_out[7:1] = 7'b0000000;

    // Entradas no utilizadas
    wire _unused = &{
        ui_in[7:1],
        uio_in,
        ena,
        clk,
        rst_n,
        1'b0
    };

endmodule
