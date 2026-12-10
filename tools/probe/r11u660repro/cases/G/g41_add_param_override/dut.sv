module sub #(parameter int P = 1) (output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  assign o = f(P, 3);
endmodule
module top(output int o);
  sub #(.P(2)) u(.o(o));
endmodule
