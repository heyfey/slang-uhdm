parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
module dut(input logic [21:0] a, output logic [31:0] y);
  if (1) begin : g
    assign y[ZB +: RB] = a;
  end
endmodule
