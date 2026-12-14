class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  typedef T T2;
  static function int f(input T2 a);
    return 0;
  endfunction
endclass
module top;
endmodule
