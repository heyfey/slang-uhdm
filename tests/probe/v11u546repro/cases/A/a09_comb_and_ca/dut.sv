module dut(input [7:0] d, output reg [7:0] q, output [7:0] q2);
  if (1) begin : g
    reg [7:0] r;
    always @* r = d ^ 8'h0f;
    always @* q = r;
    assign q2 = r;
  end
endmodule
