// v11u797: a module with a local struct read by member, instantiated by a middle module that is itself instantiated twice
module leaf (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  assign a = P.hi;
endmodule
module mid (output logic [7:0] a);
  leaf l (.a(a));
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  mid m0 (.a(a0));
  mid m1 (.a(a1));
endmodule
