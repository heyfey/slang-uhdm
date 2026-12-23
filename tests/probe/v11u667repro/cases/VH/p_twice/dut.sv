package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
interface ifp; import pk::*; s_t [1:0] v; modport m(input v); endinterface
module lp(ifp.m p, output logic [2:0] y); assign y = p.v[1]; endmodule
module mid(output logic [2:0] y); ifp i(); lp d(.p(i), .y(y)); endmodule
module top(output logic [2:0] y, output logic [2:0] z); mid m0(.y(y)); mid m1(.y(z)); endmodule
