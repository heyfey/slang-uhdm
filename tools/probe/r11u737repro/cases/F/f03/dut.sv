package p;
  localparam int unsigned N = 2;
  typedef logic [7:0] f_t;
  typedef f_t [0:N-1] a_t;
  typedef struct packed {
    a_t A;
    logic [7:0] B;
  } s_t;
  localparam s_t P = '{A: '{1, 2}, B: 8'h5};
endpackage
module sub #(parameter p::s_t X = p::P) (input logic j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
module dut (input logic j, output logic [7:0] o1, output logic [7:0] o2);
  sub u1 (.j(j), .o(o1));
  sub #(.X('{A: '{3, 4}, B: 8'h1})) u2 (.j(j), .o(o2));
endmodule
