module dut(input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    if (1) begin : h
      assign r = d;
    end
    assign q = r;
  end
endmodule
