module dut (input logic [31:0] a, output logic [63:0] o);
  typedef logic [7:0] e_t;
  e_t [1:0][1:0] v, w;
  assign v = a;
  assign w = ~a;
  assign o = {v, w};
endmodule
