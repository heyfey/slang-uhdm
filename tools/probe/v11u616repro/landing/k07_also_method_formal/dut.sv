class C;
  typedef logic [7:0] T;
endclass
class U;
  C::T x;
  function void f(C::T a);
    x = a;
  endfunction
endclass
module top;
endmodule
