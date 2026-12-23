module child #(parameter int K = 1) (output real o);
  localparam real p = 1.0/0.0;
  assign o = p + K;
endmodule
module top(output real o, output real o2);
  child #(.K(2)) u(.o(o));
  child #(.K(3)) u2(.o(o2));
endmodule
