module dut(output logic [63:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = "abc\
defg";
  end
endmodule
