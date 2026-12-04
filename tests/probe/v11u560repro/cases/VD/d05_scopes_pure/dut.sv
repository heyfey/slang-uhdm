package p;
  import "DPI-C" pure function int pf(int a);
  function int pw(int a); return pf(a); endfunction
endpackage
interface intf;
  import "DPI-C" pure function int ifn(int a);
  int v;
  initial v = ifn(2);
endinterface
program prg;
  import "DPI-C" pure function real pr(real a);
  real q;
  initial q = pr(1.0);
endprogram
module top;
  import "DPI-C" context function int cf(int a);
  import "DPI-C" pure function int mf(int a);
  intf i();
  prg pg();
  int r;
  initial r = p::pw(mf(cf(1)));
endmodule
