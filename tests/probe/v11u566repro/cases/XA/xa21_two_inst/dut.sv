module sub(input int x, output int y);
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  always_comb y = f(, x);
  initial $display(, x);
endmodule
module top;
  int a, b, c;
  sub u1 (.x(a), .y(b));
  sub u2 (.x(b), .y(c));
endmodule
