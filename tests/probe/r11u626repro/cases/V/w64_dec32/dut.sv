module dut(output logic [63:0] o);
  logic [63:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 32'd5 : '0;
  end
  assign o = 64'(lv);
endmodule
