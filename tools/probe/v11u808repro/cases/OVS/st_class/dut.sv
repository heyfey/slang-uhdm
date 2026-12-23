package q;
  class c;
    localparam p = 2'b11 + 2'b01;
  endclass
endpackage
module top(output int o);
  assign o = q::c::p;
endmodule
