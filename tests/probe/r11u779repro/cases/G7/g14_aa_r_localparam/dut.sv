module sub (input a, output o);
  localparam R = 4'b0;
  assign o = a ^ a ^ R[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
