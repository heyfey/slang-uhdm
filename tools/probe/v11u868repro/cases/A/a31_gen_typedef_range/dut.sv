module m(input logic i, output logic o); assign o = i; endmodule
module top(input logic [2:0] i, output logic [2:0] o);
  typedef logic [2:0] t3;
  if (1) begin : g
    m u[$bits(t3)-1:0] (.i(i), .o(o));
  end
endmodule
