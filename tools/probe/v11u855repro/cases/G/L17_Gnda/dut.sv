module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    wire [7:0] n1 = 2'sb10;
    wire signed [7:0] n2 = 2'sb10;
    wire st_t n6 = 2'sb10;
    wire [39:0] n9 = 2'sb10;
  end
endmodule
