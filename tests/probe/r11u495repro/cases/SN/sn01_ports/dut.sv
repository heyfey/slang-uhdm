// r11u495 grid SN (array_net), cell sn01: ANSI PORTS `[M]` of a child
// elaborated twice with different overrides (the a1_axis120 head shape) plus
// a literal-sized port and a range-form one.
module sn01_sub #(parameter int M = 4) (
  input  logic [7:0] i [M],
  output logic [7:0] o [M],
  output logic [7:0] l [3],
  output logic [7:0] r [0:M-1]
);
  for (genvar k = 0; k < M; k++) begin : g
    assign o[k] = i[k];
    assign r[k] = i[k];
  end
  assign l[0] = i[0]; assign l[1] = i[0]; assign l[2] = i[0];
endmodule
module sn01_ports (input logic [7:0] a [4], input logic [7:0] b [2],
                   output logic [7:0] oa [4], output logic [7:0] ob [2],
                   output logic [7:0] la [3], output logic [7:0] lb [3],
                   output logic [7:0] ra [4], output logic [7:0] rb [2]);
  sn01_sub #(.M(4)) u_a (.i(a), .o(oa), .l(la), .r(ra));
  sn01_sub #(.M(2)) u_b (.i(b), .o(ob), .l(lb), .r(rb));
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
