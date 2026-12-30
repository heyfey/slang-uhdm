module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [5:0] i, output logic [5:0] o);
  m u[{6}-1:0] (.i(i), .o(o));
endmodule
