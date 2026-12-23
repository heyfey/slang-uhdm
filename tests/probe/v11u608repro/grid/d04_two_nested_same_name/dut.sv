module m1 (output logic [3:0] o);
  module n (output logic [3:0] o); assign o = 4'h1; endmodule
  n u(.o(o));
endmodule
module m2 (output logic [3:0] o);
  module n (output logic [3:0] o); assign o = 4'h2; endmodule
  n u(.o(o));
endmodule
module top (output logic [3:0] a, b);
  m1 x(.o(a)); m2 y(.o(b));
endmodule
