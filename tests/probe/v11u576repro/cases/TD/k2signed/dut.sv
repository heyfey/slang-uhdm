module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic signed [7:0] e_t;
  e_t [1:0][1:0] v;
  assign v = a;
  assign o = v;
endmodule
