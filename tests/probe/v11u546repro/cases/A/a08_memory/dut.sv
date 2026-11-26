module dut(input clk, input [1:0] a, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] mem [0:3];
    always @(posedge clk) mem[a] <= d;
    assign q = mem[a];
  end
endmodule
