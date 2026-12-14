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
nettype alias_t narrowTsum with Base::Tsum;
module child;
  narrowTsum n;
  alias_t v;
endmodule
module top;
  child u1();
  child u2();
  for (genvar i = 0; i < 3; i++) begin : g
    child c();
    narrowTsum gn;
  end
endmodule
