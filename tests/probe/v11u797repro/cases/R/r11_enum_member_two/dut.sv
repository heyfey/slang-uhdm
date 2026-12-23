// v11u797: a module-local struct with an enum member read by member, two instances
module leaf #(parameter int N = 1) (output logic [1:0] a);
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { e_t m; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{m: A2, lo: 4'd2};
  assign a = P.m;
endmodule
module dut (output logic [1:0] a0, output logic [1:0] a1);
  leaf u0 (.a(a0));
  leaf #(.N(2)) u1 (.a(a1));
endmodule
