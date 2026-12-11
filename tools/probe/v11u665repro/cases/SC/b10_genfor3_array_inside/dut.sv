module dut (output logic o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] a [4];
    logic d [$high(a):0];
    assign o[i] = d[0];
  end
endmodule
