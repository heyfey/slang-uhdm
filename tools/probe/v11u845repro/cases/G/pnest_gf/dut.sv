module sub (input logic [7:0] m [2][2]);
endmodule

module top (input logic [7:0] x, y);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.m('{'{8'h1, 8'h2}, '{8'h3, 8'h4}}));
  end
endmodule
