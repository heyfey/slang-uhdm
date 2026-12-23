// pass 784 grid Q: n01 with `$left`
module dut (input logic [3:0] a [5], output logic [7:0] o);
  wire [7:0] w = $left(a);
  assign o = w;
endmodule
