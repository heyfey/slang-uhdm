parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
module dut(input logic a, input logic [31:0] w, output logic [31:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = {a, w[ZB +: RB]};
  end
endmodule
