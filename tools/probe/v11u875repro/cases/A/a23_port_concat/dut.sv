module sub(input [4:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  sub u(.a({w, P}), .o(o[0]));
endmodule
