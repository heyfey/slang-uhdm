module sub #(parameter R = 4'b0)(input a, output o, output p);
  assign o = a ^ R[0];
  assign p = a ^ R[1];
endmodule
module top(input a, output o, output p);
  sub uP(.a(a), .o(o), .p(p));
endmodule
