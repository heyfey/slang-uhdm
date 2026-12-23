module dut(input logic [7:0] a, output logic [7:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = '{7: a[i], default: a[1]};
  end
endmodule
