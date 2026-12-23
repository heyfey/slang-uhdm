module dut(output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv = 1'b1 ? 32'd5 : 32'd0;
    assign o = lv;
  end
endmodule
