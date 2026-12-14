class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  class Inner;
    static function int f(input T a);
      return 0;
    endfunction
  endclass
endclass
module top;
endmodule
