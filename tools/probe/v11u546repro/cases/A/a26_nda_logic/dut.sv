module dut(input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    assign r = d;
    wire [7:0] w = r;
    assign q = w;
  end
endmodule
