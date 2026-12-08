module dut(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? 8'd5 : '0;
  end
  assign o = g.lv;
endmodule
