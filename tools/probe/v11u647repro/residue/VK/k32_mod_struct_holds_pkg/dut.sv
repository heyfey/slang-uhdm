package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [6:0] a, output logic [6:0] b);
  typedef struct packed { logic e; pq::rec_t r; } ms_t;
  lf #(.U(ms_t)) c0 (.i(a), .o(b));
endmodule
