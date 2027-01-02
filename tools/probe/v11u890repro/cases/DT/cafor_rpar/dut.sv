module top(input a, output b);
  parameter real RP = 1.5;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(RP) bb[k] = a;
  end
endmodule
