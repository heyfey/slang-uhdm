module sub #(parameter real P = 2.5, parameter real Q = P) (output real o);
  assign o = Q;
endmodule
module top(output real o1, output real o2);
  sub #(.Q(1.5)) u1(o1);
  sub u2(o2);
endmodule
