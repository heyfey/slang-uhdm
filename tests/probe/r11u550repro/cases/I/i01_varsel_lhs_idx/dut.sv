// r11u550 I/i01: an indexed part-select in the INDEX of a two-index LHS select (always_ff).
module dut(input logic clk, input logic [5:0] wa, input logic [15:0] wd, output logic [15:0] q);
  logic [15:0] mem [8];
  always_ff @(posedge clk) begin
    for (int i = 0; i < 2; i++) mem[wa[3 +: 3]][i*8 +: 8] <= wd[i*8 +: 8];
  end
  assign q = mem[0];
endmodule
