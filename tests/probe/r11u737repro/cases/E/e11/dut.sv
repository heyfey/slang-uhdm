package p;
  typedef struct packed {
    logic [1:0][7:0] A;
    logic [7:0] N;
  } s_t;
  localparam s_t P = '{A: '{1, 2}, N: 8'h5};
endpackage
module sub #(parameter p::s_t X = p::P) (input logic [1:0] j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
module dut (input logic [1:0] j, output logic [7:0] o1, output logic [7:0] o2);
  sub u1 (.j(j), .o(o1));
  sub u2 (.j(j), .o(o2));
endmodule
