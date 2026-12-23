module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input p, output [11:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m u(e[3:0] | (p ? 1'b1 << P : 1'b0), o[4*k+3:4*k]);
  end
endmodule
module top(input [7:0] e, input p, output [11:0] o);
  mid #(.P(3)) r(e, p, o);
endmodule
