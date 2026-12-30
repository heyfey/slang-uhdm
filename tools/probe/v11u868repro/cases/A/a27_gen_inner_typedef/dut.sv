module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [2:0] i, output logic [2:0] o);
  if (1) begin : g
    typedef logic [2:0] t3;
    m u[$bits(t3)] (.i(i), .o(o));
  end
endmodule
