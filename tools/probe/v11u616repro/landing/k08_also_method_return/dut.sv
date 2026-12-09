class C;
  typedef logic [7:0] T;
endclass
class U;
  C::T x;
  function C::T g();
    return x;
  endfunction
endclass
module top;
endmodule
