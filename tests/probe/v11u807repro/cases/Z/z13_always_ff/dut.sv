module dut(input logic clk, output logic [7:0] o);
  always_ff @(posedge clk) o <= 8'b11111111 + 8'b00000001;
endmodule
