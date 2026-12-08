module dut(output logic [31:0] o);
  wire [3:0] lv;
  if (1) begin : g
    wire [31:0] lv;
    assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
  end
  assign o = g.lv;
endmodule
