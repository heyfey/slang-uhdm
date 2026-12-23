module sub #(parameter a = 0)(output int o);
  assign o = a;
endmodule
module top(output int o);
  sub u(o);
  defparam u.a = 2'b11 + 2'b01;
endmodule
