package p;
  parameter A0 = ~4'b1010;
endpackage
module top(output [7:0] o);
  assign o = p::A0;
endmodule
