class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  static function T Tsum(input T driver[]);
    Tsum.r = 0.0;
  endfunction
endclass
typedef Base::T alias_t;
typedef alias_t alias2_t;
nettype alias2_t narrowTsum with Base::Tsum;
module top;
  narrowTsum net1, net2;
  alias2_t v;
endmodule
