// v11u797: a module without parameters, with a local struct read by member, instantiated in a three-iteration generate loop
module leaf (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 'd3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.a(a[i]));
  end
endmodule
