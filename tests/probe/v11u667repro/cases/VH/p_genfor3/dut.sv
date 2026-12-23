package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
interface ifp; import pk::*; s_t [1:0] v; modport m(input v); endinterface
module lp(ifp.m p, output logic [2:0] y); assign y = p.v[1]; endmodule
module top(output logic [2:0] y [3]); for (genvar k = 0; k < 3; k++) begin : g ifp i(); lp d(.p(i), .y(y[k])); end endmodule
