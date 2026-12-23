module top(output logic [71:0] a [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    assign a[g] = '{default: 1'b1};
  end
endmodule
