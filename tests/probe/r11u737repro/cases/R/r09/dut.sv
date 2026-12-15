package p;
  localparam int unsigned N = 4;
  typedef logic [N-1:0][7:0] t_t;
  typedef struct packed {
    t_t A;
    logic [7:0] B;
  } s_t;
endpackage
module dut #(parameter p::s_t X = '{A: '{1, 2, 3, 4}, B: 8'h5}) (input logic [1:0] j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
