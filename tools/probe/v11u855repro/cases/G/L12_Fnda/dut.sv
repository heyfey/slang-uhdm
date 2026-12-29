module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  for (genvar i = 0; i < 3; i++) begin : f
    wire [7:0] n1 = 'hA5;
    wire signed [7:0] n2 = 'hA5;
    wire st_t n6 = 'hA5;
    wire [39:0] n9 = 'hA5;
  end
endmodule
