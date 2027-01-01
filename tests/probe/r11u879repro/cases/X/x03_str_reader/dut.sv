module top(output [63:0] o);
  parameter S1 = "ABC";
  parameter [64:1] S2 = "MODE";
  parameter string S3 = "XY";
  localparam [64:1] T1 = S1;
  localparam [64:1] T2 = S2;
  localparam [40:1] T3 = S1;
  localparam T4 = S2;
  localparam string T5 = S3;
  assign o = T1 ^ T2 ^ T3 ^ T4;
endmodule
