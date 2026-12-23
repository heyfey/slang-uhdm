module top #(parameter int W = 4) (input logic clk, input logic [W-1:0] a, output logic [W-1:0] o);
  typedef logic [W-1:0] mubi_t;
  mubi_t q;
  always_ff @(posedge clk) q <= a;
  assign o = q;
endmodule
