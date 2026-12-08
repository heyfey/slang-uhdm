module dut(output logic [7:0] o);
  logic [7:0] r [2];
  for (genvar i = 0; i < 2; i++) begin : gf
    assign r[i] = (i == 0) ? 8'd5 : 8'd6;
  end
  assign o = r[0];
endmodule
