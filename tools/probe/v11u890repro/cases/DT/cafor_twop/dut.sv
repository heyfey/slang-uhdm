module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(P,Q) bb[k] = a;
  end
endmodule
