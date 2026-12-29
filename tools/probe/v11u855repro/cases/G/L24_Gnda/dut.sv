module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    wire [7:0] n1 = '1;
    wire signed [7:0] n2 = '1;
    wire st_t n6 = '1;
    wire [39:0] n9 = '1;
  end
endmodule
