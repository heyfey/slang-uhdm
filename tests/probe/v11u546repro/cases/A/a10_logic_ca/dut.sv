module dut(input [7:0] d, output [7:0] q);
  if (1) begin : g
    logic [7:0] r;
    assign r = d;
    assign q = r;
  end
endmodule
