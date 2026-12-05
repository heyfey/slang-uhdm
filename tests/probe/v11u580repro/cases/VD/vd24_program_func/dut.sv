// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
program prg(output int b);
  function automatic int f(input int v [N]);
    return v[0];
  endfunction
  int a [N];
  initial begin
    a[0] = 1; a[1] = 2;
    b = f(a);
  end
endprogram
module top(output int b);
  prg pp(.b(b));
endmodule
