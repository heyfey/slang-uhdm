package q;
  localparam a = 2'b11;
endpackage
module top import q::*; (output int o);
  localparam p = a + 2'b01;
  assign o = p;
endmodule
