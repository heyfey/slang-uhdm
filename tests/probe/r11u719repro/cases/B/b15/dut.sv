module top;
  class Base;
    typedef struct {
      real r;
      bit [31:0] data;
    } T;
    static function int f(input T a);
      return 0;
    endfunction
  endclass
endmodule
