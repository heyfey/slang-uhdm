module child(wire [3:0] a);
endmodule
module dut(input logic [3:0] x);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.a(x));
  end
endmodule
