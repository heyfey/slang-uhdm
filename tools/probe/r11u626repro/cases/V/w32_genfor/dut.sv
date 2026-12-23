module dut(output logic [31:0] o);
  logic [31:0] lv;
  for (genvar i = 0; i < 1; i++) begin : g
    assign lv = (i == 0) ? 8'd5 : '0;
  end
  assign o = lv;
endmodule
