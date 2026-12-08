module dut(output logic [31:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : 32'd0;
  end
  assign o = lv;
endmodule
