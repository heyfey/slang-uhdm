module dut(output logic [31:0] o);
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : 32'd0;
  end
  assign o = g.lv;
endmodule
