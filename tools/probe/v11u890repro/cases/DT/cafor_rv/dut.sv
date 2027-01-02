module top(input a, output b);
  real rv;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #rv bb[k] = a;
  end
endmodule
