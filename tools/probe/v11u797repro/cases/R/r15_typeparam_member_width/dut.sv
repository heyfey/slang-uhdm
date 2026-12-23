// v11u797: a module-local struct whose member TYPE is a type parameter, two instances with different types
module leaf #(parameter type T = logic [7:0]) (output logic [7:0] a);
  typedef struct packed { T hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 3, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut (output logic [7:0] a0, output logic [7:0] a1);
  leaf u0 (.a(a0));
  leaf #(.T(logic [3:0])) u1 (.a(a1));
endmodule
