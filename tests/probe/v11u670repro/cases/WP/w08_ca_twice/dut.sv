module m(output logic [71:0] a);
  assign a = '{default: 1'b1};
endmodule
module top(output logic [71:0] a, output logic [71:0] b);
  m u1(.a(a));
  m u2(.a(b));
endmodule
