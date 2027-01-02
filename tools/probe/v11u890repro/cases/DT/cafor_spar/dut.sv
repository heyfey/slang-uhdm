module top(input a, output b);
  specparam SP = 5;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #SP bb[k] = a;
  end
endmodule
