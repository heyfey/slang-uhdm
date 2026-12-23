package p;
  localparam int unsigned N = 4;
  typedef logic [N-1:0][7:0] t_t;
  typedef struct packed {
    t_t A;
    logic [7:0] B;
  } s_t;
  localparam s_t P = '{A: '{1, 2, 3, 4}, B: 8'h5};
endpackage
module sub #(parameter p::s_t X = p::P) (input logic [1:0] j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
module dut (input logic [1:0] j, output logic [7:0] o1, output logic [7:0] o2);
  sub u1 (.j(j), .o(o1));
  sub #(.X('{A: '{5, 6, 7, 8}, B: 8'h1})) u2 (.j(j), .o(o2));
endmodule
