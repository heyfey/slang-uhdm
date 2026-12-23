module dut (output logic [7:0] o);
  bit [3:0][1:0] bp;
  if (1) begin : g
    wire [7:0] w = $size(bp);
    assign o = w;
  end
endmodule
