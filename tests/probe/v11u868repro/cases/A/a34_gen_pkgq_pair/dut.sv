package pkg; typedef logic [2:0] t3; endpackage
module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [2:0] i, output logic [2:0] o);
  import pkg::*;
  if (1) begin : g
    m u[$bits(pkg::t3)] (.i(i), .o(o));
  end
endmodule
