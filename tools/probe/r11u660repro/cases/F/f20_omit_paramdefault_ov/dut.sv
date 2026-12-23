module sub #(parameter int Q = 2) (output int o);
  function automatic int f(int a, int b = Q); return a + b; endfunction
  assign o = f(1);
endmodule
module top(output int o);
  sub #(.Q(5)) u(.o(o));
endmodule
