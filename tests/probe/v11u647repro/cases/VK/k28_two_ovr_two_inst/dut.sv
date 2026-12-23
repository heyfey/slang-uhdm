package pq;
  typedef logic [2:0] nib_t;
  typedef logic [1:0] two_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef struct packed { two_t lo; two_t hi; } rec4_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b, input logic [3:0] a2, output logic [3:0] b2);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
  lf #(.U(pq::rec4_t)) c1 (.i(a2), .o(b2));
endmodule
