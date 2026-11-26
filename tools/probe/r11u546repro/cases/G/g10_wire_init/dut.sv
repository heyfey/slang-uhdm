module dut(input wire [7:0] d, output wire [7:0] q);
  if (1) begin : g
    wire [7:0] r = d;
    assign q = r;
  end
endmodule
