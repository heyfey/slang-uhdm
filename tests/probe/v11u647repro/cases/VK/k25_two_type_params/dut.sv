package pq;
  typedef logic [2:0] nib_t;
  typedef logic [1:0] two_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef struct packed { two_t lo; two_t hi; } rec4_t;
endpackage

module lf #(parameter type U = logic [5:0], parameter type W = logic [3:0]) (input U i, input W j, output U o, output W p);
  assign o = i;
  assign p = j;
endmodule
module dut (input logic [5:0] a, input logic [3:0] a2, output logic [5:0] b, output logic [3:0] b2);
  lf #(.U(pq::rec_t), .W(pq::rec4_t)) c0 (.i(a), .j(a2), .o(b), .p(b2));
endmodule
