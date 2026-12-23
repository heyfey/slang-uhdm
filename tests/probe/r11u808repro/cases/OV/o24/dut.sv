module m #(parameter p = 1'b1 + 1'b1) (output int o);
  assign o = p;
endmodule
module top(output int o);
  m u (.o(o));
endmodule
