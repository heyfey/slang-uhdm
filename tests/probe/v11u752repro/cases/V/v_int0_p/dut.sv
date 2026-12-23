package pk;
  
  parameter int P = '0;
endpackage
module top(output int o);
  always_comb o = pk::P;
endmodule
