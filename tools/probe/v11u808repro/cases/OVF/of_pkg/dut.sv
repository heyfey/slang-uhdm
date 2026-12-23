package q;
  localparam a = 2'b11;
endpackage
module top(output int o);
  localparam p = q::a + 2'b01;
  assign o = p;
endmodule
