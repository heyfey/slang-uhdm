module top(output wire [39:0] b1, output wire [39:0] b2, output wire [39:0] b3,
           output wire [39:0] b4);
  wire [39:0] n1 = 'b1z;
  wire [39:0] n2 = 'b01x;
  wire [39:0] n3 = 'b10z;
  wire [39:0] n4 = 'bz1;
  assign b1 = n1; assign b2 = n2; assign b3 = n3; assign b4 = n4;
endmodule
