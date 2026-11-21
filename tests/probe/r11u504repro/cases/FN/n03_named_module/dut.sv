// r11u504 FN control: the named call in a MODULE function return.
module top(input int i, output int o);
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return f(.b(y), .a(x)); endfunction
  assign o = c(i, 2);
endmodule
