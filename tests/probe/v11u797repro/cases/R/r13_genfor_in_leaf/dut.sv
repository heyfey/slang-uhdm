// v11u797: the struct read by member stands inside a three-iteration generate loop of a module instantiated twice
module leaf #(parameter int N = 1) (output logic [7:0] a [3]);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = P.hi;
  end
endmodule
module dut (output logic [7:0] a0 [3], output logic [7:0] a1 [3]);
  leaf u0 (.a(a0));
  leaf #(.N(2)) u1 (.a(a1));
endmodule
