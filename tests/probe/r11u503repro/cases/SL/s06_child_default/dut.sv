module sub #(parameter int F = 4'b1010, parameter int G = 4'sb1010)(output int o, output int q);
  assign o = F;
  assign q = G;
endmodule
module top(output int o, output int q);
  sub u(.o(o), .q(q));
endmodule
