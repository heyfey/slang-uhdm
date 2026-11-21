module child #(parameter int F = 0) (output int o);
  assign o = F;
endmodule
module top(output int o);
  child c(.o(o));
  defparam c.F = 4'sb1010;
endmodule
