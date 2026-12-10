package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i [2], output U o [2]);
  assign o = i;
endmodule
module dut (input logic [5:0] a [2], output logic [5:0] b [2]);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
