class C;
  static function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
endclass
module top();
  localparam P = C::f(3);
endmodule
