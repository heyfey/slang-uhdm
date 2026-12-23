// r11u495 grid SP, cell sp02: MODULE-LOCAL unpacked-array parameters — the
// view that keeps the compile-time shape (control: size stays 1).
module sp02_sub #(parameter int N = 2) (input logic s, output int o, output int p);
  localparam int A [N] = '{3, 5};
  localparam int B [2] = '{4, 6};
  assign o = A[s];
  assign p = B[s];
endmodule
module sp02_mod_localparam (input logic s, output int o, p);
  sp02_sub u (.s(s), .o(o), .p(p));
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
