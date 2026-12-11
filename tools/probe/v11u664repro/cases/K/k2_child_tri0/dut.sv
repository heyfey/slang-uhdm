module child(tri0 [1:0] a);
endmodule
module dut(input logic [1:0] x);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.a(x));
  end
endmodule
