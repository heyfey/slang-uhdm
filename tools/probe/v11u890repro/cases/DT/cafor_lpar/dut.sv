module top(input a, output b);
  localparam L = 4;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #L bb[k] = a;
  end
endmodule
