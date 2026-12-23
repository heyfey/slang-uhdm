module dut(input wire [7:0] d, output wire [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    assign r = d;
    assign q = r;
  end
endmodule
