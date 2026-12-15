package p;
  typedef struct packed {
    logic [1:0][1:0][31:0] A;
    logic [7:0] N;
  } s_t;
  localparam s_t P = '{A: '{'{1, 2}, '{3, 4}}, N: 8'h5};
endpackage
module dut #(parameter p::s_t X = p::P) (input logic [1:0] j, output logic [7:0] o);
  assign o = X.A[j][1];
endmodule
