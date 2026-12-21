package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  class K; static function int m (int x); return f(x); endfunction endclass
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
