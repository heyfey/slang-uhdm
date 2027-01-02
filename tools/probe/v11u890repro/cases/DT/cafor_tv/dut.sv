module top(input a, output b);
  time tv;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(tv) bb[k] = a;
  end
endmodule
