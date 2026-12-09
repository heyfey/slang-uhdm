class C;
  typedef int T;
endclass
class U;
  C::T x;
  function void f();
    C::T loc;
    loc = x;
  endfunction
endclass
module top;
endmodule
