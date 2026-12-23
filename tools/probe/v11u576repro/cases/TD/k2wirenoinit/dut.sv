module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] e_t;
  wire e_t [1:0][1:0] n;
  assign n = a;
  assign o = n;
endmodule
