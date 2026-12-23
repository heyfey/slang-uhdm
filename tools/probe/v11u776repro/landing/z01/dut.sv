package q;
  function automatic int g(int a, int b = 3, bit [7:0] c = 8'd5);
    return a + b + c;
  endfunction
endpackage
package p;
  function automatic int f(int a, int b = 7);
    return a + b;
  endfunction
  function automatic int h1(int x);
    return f(x) * 2;
  endfunction
  function automatic int h2(int x);
    return (f(x));
  endfunction
  function automatic int h3(int x);
    int t;
    t = f(x);
    return t + q::g(x);
  endfunction
  function automatic int h4(int x);
    if (x > 0) return f(x);
    return q::g(x, 1);
  endfunction
  function automatic int h5(int x);
    return f(f(x)) + f(x, 2);
  endfunction
  task automatic tk(int x, output int y);
    y = f(x);
  endtask
  class c;
    static function int m(int x);
      return f(x);
    endfunction
  endclass
  parameter int P = f(1);
endpackage
module top;
  int v;
  int w;
  assign w = (p::f(v)) + p::h1(v);
  initial v = p::h2(1) + p::h3(2) + p::h4(3) + p::h5(5) + p::P;
endmodule
