class base; endclass
class R;
  extern static function void f(string scope, int models, base accessor);
endclass
function void R::f(string scope, int models, base accessor);
endfunction
module top;
  initial begin
    R::f("*", 1, null);
  end
endmodule
