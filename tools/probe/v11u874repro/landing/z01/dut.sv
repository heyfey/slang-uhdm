package pk;
  class c;
    int x;
    extern function int get(int k = 2);
    extern task put(input int v, output bit ok);
    extern static function void reset();
    extern protected virtual function string name();
    function int twice();
      return 2 * x;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
