module sub(input [3:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output o);
  parameter signed [3:0] P = 5;
  sub u(.a(P), .o(o));
endmodule
