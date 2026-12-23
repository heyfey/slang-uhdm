module dut (output logic [1:0][3:0][7:0] w);
  for (genvar i = 0; i < 2; i++) begin : g
    assign w[i] = '{i, i + 1, 8'd2, 8'd3};
  end
endmodule
