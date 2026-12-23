// RESIDUE (r11u580) — a $unit-sized RANGE `[W-1:0]` on a module TASK argument: golden keeps the vpiSubOp with the bound ref, ours folds it to INT 2 (a fold rule, not the binding law)
localparam int W = 3;
module top(input logic a, output logic p);
  task automatic t(input logic v [W-1:0], output logic r);
    r = v[0];
  endtask
  logic y [W];
  assign y = '{a, a, a};
  always_comb t(y, p);
endmodule
