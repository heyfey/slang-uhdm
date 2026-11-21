module top;
  for (genvar g = 0; g < 2; g++) begin : gl
    process p;
    initial p = process::self();
  end
endmodule
