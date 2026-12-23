// v11u797: a module-local struct whose member width is a module parameter, two instances with different N
module leaf #(parameter int N = 8) (output logic [7:0] a);
  typedef struct packed { logic [N-1:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf u0 (.a(a0));
  leaf #(.N(4)) u1 (.a(a1));
endmodule
