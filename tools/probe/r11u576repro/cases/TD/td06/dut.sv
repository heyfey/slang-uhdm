module dut (input logic [15:0] a, output logic [63:0] o);
  typedef logic [15:0] w_t;
  typedef w_t [1:0] p_t;
  wire p_t [1:0][0:0] x;
  assign x = {a, a, a, a};
  assign o = x;
endmodule
