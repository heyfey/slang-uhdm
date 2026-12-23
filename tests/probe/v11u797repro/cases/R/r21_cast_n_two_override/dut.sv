// v11u797: control of r10: two instances, both overriding N
module leaf #(parameter int N = 1) (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'(N), lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf #(.N(3)) u0 (.a(a0));
  leaf #(.N(2)) u1 (.a(a1));
endmodule
