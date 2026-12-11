package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
interface ifp; import pk::*; s_t [1:0] v; modport m(input v); endinterface
module lp(ifp.m p, output logic [2:0] y); assign y = p.v[1]; endmodule
module top(output logic [5:0] y); ifp i(); lp d [2] (.p(i), .y(y)); endmodule
