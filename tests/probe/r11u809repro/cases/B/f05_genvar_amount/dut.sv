module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, output [11:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m u(1'b1 << k, o[4*k+3:4*k]);
  end
endmodule
module top(input [7:0] e, output [11:0] o);
  mid #(.P(3)) r(e, o);
endmodule
