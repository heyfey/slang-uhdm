// v11u797: a module-local struct read by member in an instance array of two
module leaf (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a [2]);
  leaf u [1:0] (.a(a));
endmodule
