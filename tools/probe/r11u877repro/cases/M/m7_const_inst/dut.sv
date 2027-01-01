module sub (output wire signed [2:0] sgn);
  assign sgn = 3'sh7;
endmodule

module top (output wire signed [2:0] s);
  sub sub (.sgn(s));
endmodule
