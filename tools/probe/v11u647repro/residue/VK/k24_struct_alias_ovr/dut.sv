package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef rec_t rec2_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b);
  lf #(.U(pq::rec2_t)) c0 (.i(a), .o(b));
endmodule
