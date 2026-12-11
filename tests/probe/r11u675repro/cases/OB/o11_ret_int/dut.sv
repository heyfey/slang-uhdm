class R;
  extern static function int f(int a);
endclass
function int R::f(int a);
  return a;
endfunction
module top;
  int x;
  initial begin
    x = R::f(1);
  end
endmodule
