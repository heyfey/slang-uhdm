module child #(parameter int F = 0) (output int o);
  assign o = F;
endmodule
module top(output int o);
  child #(.F(4'shA)) c(.o(o));
endmodule
