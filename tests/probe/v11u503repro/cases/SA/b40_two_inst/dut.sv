module child #(parameter int F = 4'b1100) (output int o);
  assign o = F;
endmodule
module top(output int o1, o2);
  child c1(.o(o1));
  child #(.F(4'b0011)) c2(.o(o2));
endmodule
