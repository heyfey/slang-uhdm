module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.b({>>{x[3:0], y[3:0]}}));
  end
endmodule
