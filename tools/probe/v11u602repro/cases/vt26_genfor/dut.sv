module top(output logic o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam bit [1:-1] P = 3'b101;
    assign o[g] = P[0];
  end
endmodule
