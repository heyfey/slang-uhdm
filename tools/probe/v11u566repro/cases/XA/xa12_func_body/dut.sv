package p;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  function automatic int g(int x);
    return f(, x) + p::f(, x);
  endfunction
  task automatic t(int a = 1, int b = 2); $display(, a, b); endtask
endpackage
module top;
  import p::*;
  int r;
  initial begin
    r = g(3);
    t(, 4);
    p::t(, 5);
  end
endmodule
