class top;
  bit gate;
  function void sink(int x); endfunction
  function void f(int a, bit [7:0] v);
    if (gate) sink(int'(a));
  endfunction
endclass
module m; endmodule
