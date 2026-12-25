// instances written by macros: the formal as a net and as the instance's
// name (not pasted), two instances from one macro body, a macro that calls
// a macro, positional and named connections, a parameter override, an
// instance array, inside a generate block
`define CELL(INST, IN, OUT) leaf INST (.i(IN), .o(OUT));
`define PAIR(X, Y, Z) leaf pa (.i(X), .o(Y)); leaf pb (Y, Z);
`define WIDE(INST, W, IN, OUT) wleaf #(.N(W)) INST (.i(IN), .o(OUT));
`define OUTER(INST, IN, OUT) `CELL(INST, IN, OUT)
module leaf(input logic i, output logic o);
  assign o = ~i;
endmodule
module wleaf #(parameter int N = 1) (input logic [N-1:0] i, output logic [N-1:0] o);
  assign o = i;
endmodule
module top(input logic a, input logic [3:0] v, output logic y, output logic [3:0] r, output logic [1:0] t);
  logic n0, n1, n2, n3;
  `CELL(c0, a, n0)
  `PAIR(n0, n1, n2)
  `OUTER(c1, n2, n3)
  `WIDE(w0, 4, v, r)
  leaf arr [1:0] (.i({n3, a}), .o(t));
  if (1) begin : g
    logic m;
    `CELL(c2, n3, m)
    assign y = m;
  end
endmodule
