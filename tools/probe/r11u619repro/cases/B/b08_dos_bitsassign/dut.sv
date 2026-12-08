package pk; parameter logic [2:0] P = 3'({3'({3'h1})}); endpackage
module dut(output int o);
  import pk::*;
  assign o = $bits(P);
endmodule
