package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, inout wire U io, output U o);
  assign o = i;
endmodule
module dut (input logic [5:0] a, inout wire [5:0] z, output logic [5:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .io(z), .o(b));
endmodule
