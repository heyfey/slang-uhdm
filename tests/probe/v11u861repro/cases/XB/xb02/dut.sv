module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    initial begin : nb
      int k;
      k = g;
      $my_t(k);
    end
  end
endmodule
