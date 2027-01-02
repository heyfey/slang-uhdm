module top(input a, output b);
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(1:2:3) bb[k] = a;
  end
endmodule
