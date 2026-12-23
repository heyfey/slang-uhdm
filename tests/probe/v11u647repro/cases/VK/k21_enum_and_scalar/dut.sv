package pq;
  typedef logic [2:0] nib_t;
  typedef enum logic [1:0] { A0, A1 } md_t;
  typedef struct packed { md_t m; nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));
endmodule
