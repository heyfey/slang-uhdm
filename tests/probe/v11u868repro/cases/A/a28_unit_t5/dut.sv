typedef logic [4:0] t5;
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [4:0] i, output logic [4:0] o);
  m u[$bits(t5)-1:0] (.i(i), .o(o));
endmodule
