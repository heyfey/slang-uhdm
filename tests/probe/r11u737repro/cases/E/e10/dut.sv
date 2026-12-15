package p;
  typedef struct packed {
    logic [1:0][7:0] A;
    logic [7:0] N;
  } s_t;
endpackage
module dut #(parameter p::s_t X = '{A: '{1, 2}, N: 8'h5}) (input logic [1:0] j, output logic [7:0] o);
  assign o = X.A[j];
endmodule
