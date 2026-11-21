// v11u502 VI: a single-statement body: a void cast of a call using the initialised local.
module top;
  function automatic int g(int v); return v; endfunction
  function void f;
    int a = 3;
    void'(g(a));
  endfunction
  initial f();
endmodule
