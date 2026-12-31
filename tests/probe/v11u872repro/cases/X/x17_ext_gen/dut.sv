extern module m(input a);
module top;
  for (genvar g = 0; g < 3; g++) begin : gb
    m i(.a(1'b0));
  end
endmodule
