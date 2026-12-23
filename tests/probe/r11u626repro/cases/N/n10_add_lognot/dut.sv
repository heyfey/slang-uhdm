module dut(input logic a, output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 8'd1 + !32'd0;
    assign o = lv;
  end
endmodule
