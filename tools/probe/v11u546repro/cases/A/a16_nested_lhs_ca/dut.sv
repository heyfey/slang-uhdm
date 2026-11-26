module dut(input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    assign q = r;
    if (1) begin : h
      reg [7:0] s;
      assign s = d;
      assign r = s;
    end
  end
endmodule
