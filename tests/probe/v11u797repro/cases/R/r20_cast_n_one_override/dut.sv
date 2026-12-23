// v11u797: control of r10: one instance overriding N, the member value a cast of N
module leaf #(parameter int N = 1) (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'(N), lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf #(.N(2)) u1 (.a(a1));
  assign a0 = 8'd0;
endmodule
