class R;
  static function void f(int a, int b);
  endfunction
endclass
module top;
  initial begin
    R::f(1, 2);
  end
endmodule
