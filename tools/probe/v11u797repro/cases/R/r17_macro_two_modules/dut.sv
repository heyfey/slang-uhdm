// v11u797: the typedef and the member read are written by one macro in two different modules
`define LEAF_BODY \
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t; \
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2}; \
  assign a = P.hi;
module leafa (output logic [7:0] a);
  `LEAF_BODY
endmodule
module leafb (output logic [7:0] a);
  `LEAF_BODY
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leafa u0 (.a(a0));
  leafb u1 (.a(a1));
endmodule
