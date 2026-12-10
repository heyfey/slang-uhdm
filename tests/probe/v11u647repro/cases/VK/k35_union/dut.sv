package pq;
  typedef logic [2:0] nib_t;
  typedef union packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  always_comb o = i;
endmodule
module dut (input logic [2:0] a, output logic [2:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
