package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, input U j, output U o);
  assign o = i ^ j;
endmodule
module dut (input logic [5:0] a, input logic [5:0] a2, output logic [5:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .j(a2), .o(b));
endmodule
