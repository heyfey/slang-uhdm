// a $unit:: parameter in a range
localparam int W = 6;
module dut(input logic [$unit::W-1:0] a, output logic [5:0] z);
  assign z = a;
endmodule
