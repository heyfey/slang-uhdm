module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'd5;
    logic signed [7:0] v2 = 'd5;
    bit [7:0] v3 = 'd5;
    int v4 = 'd5;
    integer v5 = 'd5;
    st_t v6 = 'd5;
    real v7 = 'd5;
    logic [39:0] v9 = 'd5;
  end
endmodule
