module top(input a, input [3:0] d, output b);
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #d bb[k] = a;
  end
endmodule
