// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
interface ifc;
  function automatic int f(input int v [N]);
    return v[0];
  endfunction
endinterface
module top(output int b);
  ifc i0();
  int a [N];
  assign a[0] = 1;
  assign a[1] = 2;
  assign b = i0.f(a);
endmodule
