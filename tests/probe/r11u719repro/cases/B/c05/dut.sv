class Base #(parameter p = 1);
  typedef struct {
    real r;
    bit [p-1:0] data;
  } T;
  static function int f(input T a);
    return 0;
  endfunction
endclass
module top;
endmodule
