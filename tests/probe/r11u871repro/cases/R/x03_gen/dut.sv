module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    logic ['d4 + 'b110 : 0] v;
  end
  if (1) begin : gi
    logic [10'h1 + 'd9 : 0] w;
  end
endmodule
