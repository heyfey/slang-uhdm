interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
  logic clk;
  always_ff @(posedge clk) a <= ~a;
endinterface
module dut (input logic clk, output logic [7:0] q);
  bif i();
  assign i.clk = clk;
  assign q = i.a;
endmodule
