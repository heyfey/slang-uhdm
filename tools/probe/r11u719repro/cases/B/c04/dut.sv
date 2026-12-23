class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
endclass
class Other;
  static function int f(input Base::T a);
    return 0;
  endfunction
endclass
module top;
endmodule
