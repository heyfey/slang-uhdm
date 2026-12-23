module dut(input logic a, output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 32'd1 + (32'd2 && 32'd3);
    assign o = lv;
  end
endmodule
