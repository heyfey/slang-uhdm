module dut(output wire [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h5a;
    assign q = r;
  end
endmodule
