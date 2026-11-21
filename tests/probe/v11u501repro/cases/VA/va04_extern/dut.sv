class Ext;
  extern static function int f(int a);
endclass
function int Ext::f(int a);
  return a + 7;
endfunction
module top(output int r);
  initial r = Ext::f(1);
endmodule
