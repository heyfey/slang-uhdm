module top;
  bit gate;
  function void sink(int x); endfunction
  function void f(int a, bit [7:0] v);
    if (gate) sink(v[a +: 2]);
  endfunction
endmodule
