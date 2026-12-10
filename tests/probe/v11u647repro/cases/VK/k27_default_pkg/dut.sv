package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = pq::rec_t) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b);
  lf c0 (.i(a), .o(b));
endmodule
