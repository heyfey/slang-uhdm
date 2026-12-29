module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  for (genvar i = 0; i < 3; i++) begin : f
    wire [7:0] n1 = 16'hFFFF;
    wire signed [7:0] n2 = 16'hFFFF;
    wire st_t n6 = 16'hFFFF;
    wire [39:0] n9 = 16'hFFFF;
  end
endmodule
