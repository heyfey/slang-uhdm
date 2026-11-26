module dut (input logic [7:0] a, output logic [15:0] p);
  typedef logic [7:0] t8;
  localparam int W = $bits(t8 [1:0]);
  assign p = {a, a} ^ W;
endmodule
