module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    wire [7:0] n1 = 10ns;
    wire signed [7:0] n2 = 10ns;
    wire st_t n6 = 10ns;
    wire [39:0] n9 = 10ns;
  end
endmodule
