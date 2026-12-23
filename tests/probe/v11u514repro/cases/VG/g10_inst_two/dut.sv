module m(input a, logic [3:0] b, c, output o);
  assign o = a ^ b[1] ^ c[2];
endmodule
module top;
  logic a, o1, o2;
  logic [3:0] b, c;
  m u1(a, b, c, o1);
  m u2(.a(a), .b(c), .c(b), .o(o2));
endmodule
