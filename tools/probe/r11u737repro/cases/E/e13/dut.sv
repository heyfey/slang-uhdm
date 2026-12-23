package p;
  typedef struct packed {
    logic [1:0][7:0] A;
    logic [7:0] N;
  } s_t;
  localparam s_t P = '{A: '{1, 2}, N: 8'h5};
endpackage
module dut #(parameter p::s_t X = p::P) (input logic [1:0] j, output logic [7:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    logic [7:0] w;
    assign w = X.A[j];
  end
  assign o = gb[0].w;
endmodule
