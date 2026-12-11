package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
interface ifp; import pk::*; s_t [1:0] v; modport m(input v); endinterface
module lp(ifp.m p, output logic [2:0] y); assign y = p.v[1]; endmodule
module mid(ifp.m q, output logic [5:0] y); lp d [2] (.p(q), .y(y)); endmodule
module top(output logic [5:0] y); ifp i(); mid m(.q(i), .y(y)); endmodule
