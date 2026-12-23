package pk;
  parameter int N = '0;
endpackage
module top(output int o);
  assign o = pk::N;
endmodule
