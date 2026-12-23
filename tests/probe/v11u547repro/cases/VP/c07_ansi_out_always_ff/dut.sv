// varPortUnpackedIsArrayVar547: v11u547 attack VP/c07_ansi_out_always_ff
module dut(input logic clk, input logic [3:0] a, output var logic [3:0] o [2]);
  always_ff @(posedge clk) begin
    o[0] <= a;
    o[1] <= o[0];
  end
endmodule
