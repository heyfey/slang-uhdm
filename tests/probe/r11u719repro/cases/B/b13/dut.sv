class Base;
  typedef struct packed {
    logic [3:0] a;
    logic [3:0] data;
  } T;
  static function int f(input T a);
    return 0;
  endfunction
endclass
module top;
  Base::T x;
endmodule
