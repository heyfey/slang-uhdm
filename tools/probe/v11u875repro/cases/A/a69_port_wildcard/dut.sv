module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] a = 8;
  wire oo;
  sub u(.*, .o(oo));
  assign o = {3'b0, oo};
endmodule
