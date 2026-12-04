// a $unit:: variable read in always_ff
logic [5:0] uv;
module dut(input logic clk, output logic [5:0] z);
  always_ff @(posedge clk) z <= $unit::uv;
endmodule
