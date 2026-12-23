module child #(parameter real P = 1.0) (output real o);
  assign o = P;
endmodule
module top(output real o1, output real o2, output real o3);
  child #(.P(2.5/0.0)) u1(.o(o1));
  child #(.P(2.5/0.0)) u2(.o(o2));
  child #(.P(1.0/0.0)) u3(.o(o3));
endmodule
