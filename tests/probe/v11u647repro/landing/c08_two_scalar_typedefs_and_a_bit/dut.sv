package pq;
  typedef logic [2:0] nib_t;
  typedef logic signed [1:0] sg_t;
  typedef struct packed { nib_t lo; sg_t s; logic f; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
