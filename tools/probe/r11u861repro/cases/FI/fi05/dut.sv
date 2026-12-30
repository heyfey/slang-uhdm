module top;
  int j;
  for (genvar g = 0; g < 3; g++) begin : gb
    int i;
    initial for (; i < g; i++) j++;
  end
endmodule
