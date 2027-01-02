module top(input a, output b);
  wire [3:0] wn;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(wn) bb[k] = a;
  end
endmodule
