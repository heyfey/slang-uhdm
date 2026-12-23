package pk;
  
  parameter int P = '0;
endpackage
module top(output int o);
  assign o = pk::P;
endmodule
