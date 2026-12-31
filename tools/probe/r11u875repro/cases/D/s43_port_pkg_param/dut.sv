package pk;
  parameter [3:0] P = 8;
endpackage

module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 9;
  sub u(.a(pk::P), .o(o));
endmodule
