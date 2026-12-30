module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    logic [7:0] a;
    initial $my_t(g, a);
  end
endmodule
