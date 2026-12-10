package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
module mid #(parameter type U = logic [5:0]) (input U i, output U o);
  lf #(.U(U)) c1 (.i(i), .o(o));
endmodule

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b);
  mid #(.U(pq::rec_t)) m0 (.i(a), .o(b));
endmodule
