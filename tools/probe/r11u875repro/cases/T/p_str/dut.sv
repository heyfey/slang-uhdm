module sub(input [15:0] a, output o);
  assign o = a[0];
endmodule

module top(input [10:0] v, input w, output o);
  localparam [15:0] P = "ab";
  sub u(.a(P), .o(o));
endmodule
