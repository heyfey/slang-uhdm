module n;
  function int h(input int x); return x; endfunction
endmodule
module m;
  n v();
  function int f(input int x); return x; endfunction
  task g(input int x); endtask
endmodule
module top;
  m u();
  int y;
  task g2(input int x); y = x; endtask
  initial begin
    if (u.
      f(1) == 1) y = 2;
  end
endmodule
