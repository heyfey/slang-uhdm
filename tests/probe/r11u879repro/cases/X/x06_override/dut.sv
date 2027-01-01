module sub #(parameter real P = 2.0) (output real o);
  localparam real Q = P;
  assign o = Q;
endmodule
module top(output real o1, output real o2, output real o3);
  sub #(.P(4.5)) u1(o1);
  sub #(.P(3.0)) u2(o2);
  sub u3(o3);
endmodule
