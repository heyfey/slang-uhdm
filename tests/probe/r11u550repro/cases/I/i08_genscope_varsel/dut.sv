// r11u550 I/i08: the genscope_memory_byte_enable_write shape, a gen-for instance index.
module dut(input logic clk, input logic [5:0] wa, input logic [31:0] wd, output logic [15:0] q);
  for (genvar n = 0; n < 2; n++) begin
    logic [15:0] mem_reg [8];
    always_ff @(posedge clk)
      for (int i = 0; i < 2; i++) mem_reg[wa[3*n +: 3]][i*8 +: 8] <= wd[16*n+i*8 +: 8];
  end
  assign q = '0;
endmodule
