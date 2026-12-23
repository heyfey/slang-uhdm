package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
module sub #(parameter type V = logic) (input V p, output V q);
  assign q = p;
endmodule

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  sub #(.V(U)) s0 (.p(i), .q(o));
endmodule
module dut (input logic [5:0] a, output logic [5:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
