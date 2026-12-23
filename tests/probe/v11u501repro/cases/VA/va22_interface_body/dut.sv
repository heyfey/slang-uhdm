class U;
  static function int f(int a); return a + 1; endfunction
endclass
interface ifc;
  int s;
  initial s = U::f(1);
endinterface
program prg(output int r);
  initial r = U::f(2);
endprogram
module top(output int r);
  ifc i0();
  prg p0(.r(r));
endmodule
