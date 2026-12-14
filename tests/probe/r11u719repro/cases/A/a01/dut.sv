class Base #(parameter p = 1);
  typedef struct {
    real r;
    bit [p-1:0] data;
  } T;
  static function T Tsum(input T driver[]);
    Tsum.r = 0.0;
    Tsum.data = 0;
  endfunction
endclass
typedef Base#(32) MyBaseT;
typedef MyBaseT::T alias_t;
module top;
  alias_t v;
endmodule
