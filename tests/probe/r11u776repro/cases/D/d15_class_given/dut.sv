class c;
  function int f(int x, int y = 2); return x * y; endfunction
  function int g(int x); return f(x, 3); endfunction
endclass
module top; endmodule
