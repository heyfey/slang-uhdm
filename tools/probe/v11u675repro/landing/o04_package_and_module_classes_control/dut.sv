package pk;
  class P;
    extern static function void f(int a);
  endclass
  function void P::f(int a);
  endfunction
endpackage
class Q;
  static function void f(int a);
  endfunction
endclass
module top;
  import pk::*;
  class M;
    extern static function void f(int a);
  endclass
  function void M::f(int a);
  endfunction
  initial begin
    P::f(1);
    pk::P::f(2);
    Q::f(3);
    M::f(4);
  end
endmodule
