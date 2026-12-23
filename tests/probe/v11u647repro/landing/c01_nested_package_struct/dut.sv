package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t n; logic f; } in_t;
  typedef struct packed { in_t s; nib_t lo; } rec_t;
endpackage

module lf #(parameter type U = logic [6:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [6:0] a, output logic [6:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
