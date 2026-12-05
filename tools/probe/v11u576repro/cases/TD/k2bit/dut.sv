module dut (input logic [15:0] a, output logic [31:0] o);
  typedef bit [7:0] e_t;
  e_t [1:0][1:0] v;
  assign v = {a, a};
  assign o = v;
endmodule
