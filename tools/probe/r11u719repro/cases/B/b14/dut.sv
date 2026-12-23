class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  extern static function int f(input T a);
endclass
function int Base::f(input T a);
  return 0;
endfunction
module top;
endmodule
