module dut(output logic [23:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] t;
    assign t = 8'b11111111 + 8'b00000001;
    assign o[i*8 +: 8] = t;
  end
endmodule
