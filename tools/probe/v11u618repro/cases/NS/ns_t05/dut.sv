module child (output real o);
  parameter real P = 0.0;
  assign o = P;
endmodule
module top #(parameter real X [1] = '{1.5}) (output real o);
  child #(.P(X[0] * 2.0)) u(.o(o));
endmodule
