module dut(input wire [7:0] d, output wire [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h00;
    reg [7:0] t;
    assign t = r;
    assign q = t;
  end
endmodule
