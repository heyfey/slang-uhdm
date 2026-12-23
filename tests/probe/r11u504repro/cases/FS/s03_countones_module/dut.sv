// r11u504 FS control: the same call under $countones in a MODULE function return.
module top(input int i, output int o);
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(x)); endfunction
  assign o = c(i);
endmodule
