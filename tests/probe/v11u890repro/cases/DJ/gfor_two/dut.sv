module top(input a, output b);
  reg [3:0] rg;
  wire [3:0] wn;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    buf #(rg, wn) n (bb[k], a);
  end
endmodule
