module top;
bit gate;
function void sink(int x); endfunction
function automatic void f(int a);
  if (gate) sink(int'(a));
endfunction
endmodule
