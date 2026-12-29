module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  for (genvar i = 0; i < 3; i++) begin : f
    wire [7:0] n1 = 8'd200;
    wire signed [7:0] n2 = 8'd200;
    wire st_t n6 = 8'd200;
    wire [39:0] n9 = 8'd200;
  end
endmodule
