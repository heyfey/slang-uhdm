module dut (input logic [31:0] a, output logic [31:0] o);
  localparam int K = 3;
  typedef logic [K+4:0] e_t;
  e_t [K-2:0][(K>>1):0] v;
  assign v = a;
  assign o = v;
endmodule
