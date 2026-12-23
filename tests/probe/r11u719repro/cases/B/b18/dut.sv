class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  static function int f(input T a[2]);
    return 0;
  endfunction
endclass
class Sub extends Base;
  static function int g(input T b);
    return 0;
  endfunction
endclass
module top;
endmodule
