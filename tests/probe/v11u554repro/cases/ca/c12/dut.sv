// a ranged size-cast parameter in a module (not a package: the law abstains)
module dut (input logic [9:0] a, output logic y);
  localparam [9:0] M = 10'(17);
  assign y = a == M;
endmodule
