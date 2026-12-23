package p;
  function automatic int f(int x); return x * 2; endfunction
endpackage
class c #(int N = 2);
  function int g(); return p::f(N); endfunction
endclass
module top;
  c #(3) a; c #(4) b; int r;
  initial begin a = new; b = new; r = a.g() + b.g(); end
endmodule
