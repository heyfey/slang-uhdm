package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input logic c, input U i, output logic [5:0] o);
  U r;
  always_ff @(posedge c) r <= i;
  assign o = r;
endmodule
module dut (input logic c, input logic [5:0] a, output logic [5:0] b);
  lf #(.U(pq::rec_t)) c0 (.c(c), .i(a), .o(b));
endmodule
