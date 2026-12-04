`default_nettype none

module tt_um_CIO_pwm (
    input  wire [7:0] ui_in,    // Entrada de 8 bits: ciclo de trabajo (0-255)
    output wire [7:0] uo_out,   // Salida: uo_out[0] = PWM
    input  wire [7:0] uio_in,   // IOs: entrada (no usado)
    output wire [7:0] uio_out,  // IOs: salida (no usado)
    output wire [7:0] uio_oe,   // IOs: habilitación (0 = entrada)
    input  wire       ena,      // Siempre en 1 cuando el diseño está activo
    input  wire       clk,      // Reloj del sistema
    input  wire       rst_n     // Reset activo en bajo
);

    reg [7:0] counter;
    reg       pwm_out;

    always @(posedge clk) begin
        if (!rst_n) begin
            counter <= 8'd0;
            pwm_out <= 1'b0;
        end else begin
            counter <= counter + 8'd1;
            // Comparación: si ui_in es 255, entrega 100% constante
            pwm_out <= (counter < ui_in) || (ui_in == 8'hFF);
        end
    end

    // Salida PWM en el bit 0; el resto en 0
    assign uo_out[0]   = pwm_out;
    assign uo_out[7:1] = 7'b0000000;

    // Pines bidireccionales deshabilitados
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    // Evita warnings de señales sin usar en Verilator/Yosys
    wire _unused = &{ena, uio_in, 1'b0};

endmodule


  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, 1'b0};

endmodule
