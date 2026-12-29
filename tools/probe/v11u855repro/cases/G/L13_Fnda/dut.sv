module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  for (genvar i = 0; i < 3; i++) begin : f
    wire [7:0] n1 = 'b101;
    wire signed [7:0] n2 = 'b101;
    wire st_t n6 = 'b101;
    wire [39:0] n9 = 'b101;
  end
endmodule
