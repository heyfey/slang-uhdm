package pk;
  localparam int T [0:1] = '{3, 4};
endpackage
module top (output int o);
  assign o = pk::T[ 0 ];
endmodule
