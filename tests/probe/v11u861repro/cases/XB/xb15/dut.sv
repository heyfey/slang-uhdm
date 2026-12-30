module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    initial begin : nb
      $my_t(g);
    end
  end
endmodule
