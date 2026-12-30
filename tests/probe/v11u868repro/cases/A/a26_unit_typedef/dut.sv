typedef logic [2:0] t3;
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [2:0] i, output logic [2:0] o);
  m u[$bits(t3)] (.i(i), .o(o));
endmodule
