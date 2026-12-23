module sub #(parameter int P = 0) (input int i, output int o);
  assign o = i + P;
endmodule
module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  int x, y;
  sub #(.P(f(, 5))) u (.i(f(, x)), .o(y));
endmodule
