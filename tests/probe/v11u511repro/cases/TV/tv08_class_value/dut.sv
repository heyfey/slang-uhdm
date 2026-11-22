class C;
  typedef union tagged { int i; void n; } u;
  u m;
  function void set(int k); m = tagged i k; endfunction
endclass
module top;
  C c;
  initial begin c = new; c.set(3); end
endmodule
