package pq;
  typedef logic flag_t;
  typedef struct packed { flag_t f; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
