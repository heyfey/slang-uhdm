package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U [1:0] i, output U [1:0] o);
  assign o = i;
endmodule
module dut (input logic [11:0] a, output logic [11:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
