module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y, input logic s);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.b({<<{x}}));
  end
endmodule
