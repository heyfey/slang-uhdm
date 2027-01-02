module top(input a, output b);
  reg [3:0] rg;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #rg bb[k] = a;
  end
endmodule
