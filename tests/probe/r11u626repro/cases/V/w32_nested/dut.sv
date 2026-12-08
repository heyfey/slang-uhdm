module dut(output logic [63:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? (1'b0 ? 8'd1 : 8'd7) : '0;
  end
  assign o = 64'(lv);
endmodule
