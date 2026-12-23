module dut(output logic [63:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
  end
  assign o = {g[0].lv, g[1].lv};
endmodule
