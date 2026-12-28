module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y);
  for (genvar g = 0; g < 1; g++) begin : G
    sub u (.b(x inside {8'd1, 8'd2}));
  end
endmodule
