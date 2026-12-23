module top(output wire [39:0] b1, output wire [39:0] b2, output wire [39:0] b3,
           output wire [39:0] b4, output wire [39:0] b5, output wire [39:0] b6,
           output wire [39:0] b7, output wire [39:0] b8);
  wire [39:0] n1 = 'b1010;
  wire [39:0] n2 = 'b1;
  wire [39:0] n3 = 'sb1010;
  wire [39:0] n4 = 'b1z;
  wire [39:0] n5 = 'h8000000x;
  wire [39:0] n6 = 'o7z;
  wire [39:0] n7 = 'h0000_0000_0000_0000_F;
  wire [39:0] n8 = 'b10000000000000000000000000000000;
  assign b1 = n1; assign b2 = n2; assign b3 = n3; assign b4 = n4;
  assign b5 = n5; assign b6 = n6; assign b7 = n7; assign b8 = n8;
endmodule
