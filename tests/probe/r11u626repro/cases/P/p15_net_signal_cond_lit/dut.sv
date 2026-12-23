module dut(input logic a, output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv;
    assign lv = a ? 8'd5 : 32'd0;
  end
  assign o = g.lv;
endmodule
