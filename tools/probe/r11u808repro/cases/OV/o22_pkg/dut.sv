package pk;
  localparam p = 1'b1 + 1'b1;
endpackage
module top(output int o);
  assign o = pk::p;
endmodule
