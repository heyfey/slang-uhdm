module top(output wire [32:0] a33, output wire [63:0] a64, output wire [64:0] a65,
           output wire [69:0] a70, output wire [15:0] a16);
  assign a33 = 'hFFFFFFFFFFFFFFFF;
  assign a64 = 'hFFFFFFFFFFFFFFFF;
  assign a65 = 'hFFFFFFFFFFFFFFFF;
  assign a70 = 'h1_0000_0000_0000_0000;
  assign a16 = 'h8000_8000_8000;
endmodule
