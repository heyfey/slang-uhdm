package p;
  interface class A;
    typedef int T;
    parameter int W = 4;
    localparam int L = 2;
    pure virtual function T get(T x);
  endclass
  class k implements A;
    virtual function A::T get(A::T x); return x; endfunction
  endclass
endpackage
module top; p::k o; endmodule
