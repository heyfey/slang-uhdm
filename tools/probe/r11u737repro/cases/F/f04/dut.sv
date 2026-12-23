package p;
  localparam int unsigned N = 2;
  typedef logic [7:0] f_t;
  typedef f_t [0:N-1] a_t;
  typedef struct packed {
    a_t A;
    logic [7:0] B;
  } s_t;
endpackage
module dut #(parameter p::s_t X = '{A: '{1, 2}, B: 8'h5}) (input logic j, output logic [7:0] o);
  for (genvar g = 0; g < 2; g++) begin : gb
    logic [7:0] w;
    assign w = X.A[j];
  end
  assign o = gb[1].w;
endmodule
