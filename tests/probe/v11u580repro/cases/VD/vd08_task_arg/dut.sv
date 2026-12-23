// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
module top(input logic x, output logic b);
  task automatic t(input logic v [N], output logic o);
    o = v[0];
  endtask
  logic arr [N];
  assign arr[0] = x;
  assign arr[1] = x;
  always_comb t(arr, b);
endmodule
