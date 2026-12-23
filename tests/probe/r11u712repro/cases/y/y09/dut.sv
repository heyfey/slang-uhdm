package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  int v;
  always_comb v = q::P;
  assign a = v;
endmodule
