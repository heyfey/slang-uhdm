// v11u797: a module-local struct given by a POSITIONAL pattern, read by member, two instances
module leaf #(parameter int N = 1) (output logic [3:0] b);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{8'd3, 4'd2};
  assign b = P.lo;
endmodule
module dut (output logic [3:0] b0, output logic [3:0] b1);
  leaf u0 (.b(b0));
  leaf #(.N(2)) u1 (.b(b1));
endmodule
