module top(output [15:0] o [2:0]);
  parameter [15:0] P = "ab";
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P;
  end
endmodule
