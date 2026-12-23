module top(output [7:0] o [3]);
  parameter P = 4'b1x0x;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P;
  end
endmodule
