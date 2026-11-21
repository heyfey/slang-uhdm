// v11u502 VI: an empty-bodied paren-less function with two initialised locals.
module top;
  int g;
  function void f;
    int a = 1;
    int b = 2;
  endfunction
  initial f();
endmodule
