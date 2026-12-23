// v11u797: a module-local struct whose member width is a module parameter, one instance (control of r01)
module leaf #(parameter int N = 8) (output logic [7:0] a);
  typedef struct packed { logic [N-1:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf #(.N(4)) u1 (.a(a1));
  assign a0 = 8'd0;
endmodule
