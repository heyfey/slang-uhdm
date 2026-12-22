// pass 784 grid Q: n01 with the range `[W-1:0]` and `$left`
module dut #(parameter int W = 5) (input logic [3:0] a [W-1:0], output logic [7:0] o);
  wire [7:0] w = $left(a);
  assign o = w;
endmodule
