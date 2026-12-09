class C;
  typedef enum { A, B } T;
endclass
class U;
  C::T x;
  function void f();
    x = C::B;
  endfunction
endclass
module top;
endmodule
