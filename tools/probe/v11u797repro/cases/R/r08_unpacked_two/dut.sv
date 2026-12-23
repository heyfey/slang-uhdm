// v11u797: a module-local UNPACKED struct read by member, two instances
module leaf #(parameter int N = 1) (output logic [7:0] a);
  typedef struct { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf u0 (.a(a0));
  leaf #(.N(2)) u1 (.a(a1));
endmodule
