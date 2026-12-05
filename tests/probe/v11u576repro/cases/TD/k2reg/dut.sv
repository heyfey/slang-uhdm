module dut (input logic clk, input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] e_t;
  e_t [1:0][1:0] r;
  always_ff @(posedge clk) r <= a;
  assign o = r;
endmodule
