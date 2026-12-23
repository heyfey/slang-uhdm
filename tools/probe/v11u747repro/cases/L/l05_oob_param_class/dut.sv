package p;
  class c #(int N = 2);
    typedef int q_t[N];
    extern function void f();
  endclass
  function void c::f();
    q_t loc;
    loc[0] = 1;
  endfunction
  class u; c#(3) h; endclass
endpackage
module top; endmodule
