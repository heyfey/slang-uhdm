class R;
  extern static function void f(int a);
  extern static function void k(int a);
endclass
function void R::f(int a);
endfunction
function void R::k(int a);
endfunction
class U;
  static function void run();
    R::k(7);
  endfunction
endclass
module top #(parameter int N = 2);
  for (genvar i = 0; i < N; i++) begin : g
    initial R::f(i);
  end
  initial begin
    R::f(9);
    R::k(1);
    U::run();
  end
endmodule
