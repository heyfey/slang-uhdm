module dut (input logic [15:0] a, output logic [63:0] o);
  typedef logic [31:0] e_t;
  wire e_t [1:0][0:0] n = {a, a, a, a};
  assign o = n;
endmodule
