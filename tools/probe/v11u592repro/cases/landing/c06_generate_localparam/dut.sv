module top;
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam real R = 4;
    real x;
    initial x = R;
  end
endmodule
