package pk; parameter logic [2:0] P = 3'h1; endpackage
module dut(output int o);
  import pk::*;
  logic [$bits(P)-1:0] b;
  assign b = '1;
  assign o = int'(b);
endmodule
