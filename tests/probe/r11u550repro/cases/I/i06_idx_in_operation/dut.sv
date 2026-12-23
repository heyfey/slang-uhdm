// r11u550 I/i06: the indexed part-select sits under an operation inside the LHS index.
module dut(input logic clk, input logic [5:0] wa, input logic [15:0] wd, output logic [15:0] q);
  logic [15:0] mem [8];
  always_ff @(posedge clk) mem[wa[3 +: 3] + 3'd1] <= wd;
  assign q = mem[0];
endmodule
