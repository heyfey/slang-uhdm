module top;
  real r;
  for (genvar g = 0; g < 3; g++) begin : gl
    initial $display(1.5, g);
  end
endmodule
