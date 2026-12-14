class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  static function T Tsum();
    Tsum.r = 0.0;
  endfunction
endclass
module top;
endmodule
