module sub(output int o);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  assign o = f(1);
endmodule
module top(output int o1, output int o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
