package q;
  localparam p = 2'b11 === 2'b01;
endpackage
module top(output int o);
  assign o = q::p;
endmodule
