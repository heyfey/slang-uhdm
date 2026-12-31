module top;
  int q, w;
  for (genvar g = 0; g < 2; g++) begin : gl
    initial fork
      w = g;
      randsequence(go) go : { q = 4; }; endsequence
    join
  end
endmodule
