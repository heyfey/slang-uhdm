// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
module top(input logic x, output logic b);
  function automatic logic f(input logic v [N]);
    return v[0];
  endfunction
  logic arr [N];
  assign arr[0] = x;
  assign arr[1] = x;
  assign b = f(arr);
endmodule
