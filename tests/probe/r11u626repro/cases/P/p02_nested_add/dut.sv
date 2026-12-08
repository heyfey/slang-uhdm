module dut(output logic [31:0] o);
  if (1) begin : g
    if (1) begin : h
      logic [31:0] lv;
      assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
    end
  end
  assign o = g.h.lv;
endmodule
