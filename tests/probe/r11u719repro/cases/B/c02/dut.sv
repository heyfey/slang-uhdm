class Base;
  typedef union packed {
    logic [7:0] a;
    logic [7:0] b;
  } T;
  static function int f(input T a);
    return 0;
  endfunction
endclass
module top;
endmodule
