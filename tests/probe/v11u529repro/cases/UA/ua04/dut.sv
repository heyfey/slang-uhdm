module top(output wire [39:0] x1, output wire [39:0] x2, output wire [39:0] x3,
           output wire [39:0] x4, output wire [39:0] d1, output wire [39:0] d2,
           output wire [39:0] f1, output wire [39:0] f0);
  assign x1 = 'hx;
  assign x2 = 'h8000000x;
  assign x3 = 'bz1;
  assign x4 = 'o7z;
  assign d1 = 'd2147483648;
  assign d2 = 'sd5;
  assign f1 = '1;
  assign f0 = 'h0;
endmodule
