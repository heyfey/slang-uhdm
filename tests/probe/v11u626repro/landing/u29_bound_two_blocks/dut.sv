module dut(output logic [7:0] o, output logic [7:0] p);
  logic [7:0] r; logic [7:0] s;
  if (1) begin : ga
    assign r = 1'b1 ? 8'd5 : 8'd0;
  end
  if (1) begin : gb
    assign s = 1'b0 ? 8'd1 : 8'd2;
  end
  assign o = r; assign p = s;
endmodule
