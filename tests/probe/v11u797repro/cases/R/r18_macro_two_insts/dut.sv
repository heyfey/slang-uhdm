// v11u797: the typedef and the member read are written by a macro in one module instantiated twice
`define LEAF_BODY \
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t; \
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2}; \
  assign a = P.hi;
module leaf #(parameter int N = 1) (output logic [7:0] a);
  `LEAF_BODY
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf u0 (.a(a0));
  leaf #(.N(2)) u1 (.a(a1));
endmodule
