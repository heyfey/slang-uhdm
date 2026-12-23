class base; endclass
class R;
  extern static function void f(string scope, int models, base accessor = null);
endclass
function void R::f(string scope, int models, base accessor = null);
endfunction
module top;
  initial begin
    R::f("*", 1);
  end
endmodule
