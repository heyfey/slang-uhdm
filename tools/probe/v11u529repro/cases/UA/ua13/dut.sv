typedef logic [39:0] w_t;
module top(output wire [0:0] n1, output wire [64:0] n65, output wire signed [15:0] n16,
           output wire [39:0] nb, output wire [39:0] no, output wire [39:0] nx,
           output wire [39:0] ns, output wire [69:0] n70);
  wire [0:0] i1 = 'h3;
  wire [64:0] i65 = 'hFFFFFFFFFFFFFFFF;
  wire signed [15:0] i16 = 'sh80008000;
  wire [39:0] ib = 'b1010;
  wire [39:0] io = 'o37777777777;
  wire [39:0] ix = 'hx5;
  wire w_t is = 'h80000000;
  wire [69:0] i70 = 'h1_0000_0000_0000_0000;
  assign n1 = i1; assign n65 = i65; assign n16 = i16; assign nb = ib;
  assign no = io; assign nx = ix; assign ns = is; assign n70 = i70;
endmodule
