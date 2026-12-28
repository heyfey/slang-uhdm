module sub (input logic [7:0] a [4]);
endmodule

module top (input logic [7:0] x, y, input logic s);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.a('{x, y, x, y}));
  end
endmodule
