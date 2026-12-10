package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b, output logic [5:0] c, output logic [5:0] d);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
  lf #(.U(pq::rec_t)) c1 (.i(a), .o(c));
  lf #(.U(pq::rec_t)) c2 (.i(a), .o(d));
endmodule
