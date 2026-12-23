module dut (input logic a, output logic [31:0] o, output logic [7:0] p);
  if (1) begin : g
    logic [31:0] lv; logic [7:0] mv;
    assign lv = 1'b1 ? 32'd5 : 32'd0;
    assign mv = 1'b0 ? 8'd1 : 8'd2;
    assign o = lv; assign p = mv;
  end
endmodule
