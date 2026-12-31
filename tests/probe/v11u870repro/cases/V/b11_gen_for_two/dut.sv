module top;
  int q, w;
  for (genvar g = 0; g < 2; g++) begin : gl
    initial begin
      randsequence(go) go : { q = 4; }; endsequence
      w = g;
    end
  end
endmodule
