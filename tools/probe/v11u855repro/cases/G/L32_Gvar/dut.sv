module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 4'sh5;
    logic signed [7:0] v2 = 4'sh5;
    bit [7:0] v3 = 4'sh5;
    int v4 = 4'sh5;
    integer v5 = 4'sh5;
    st_t v6 = 4'sh5;
    real v7 = 4'sh5;
    logic [39:0] v9 = 4'sh5;
  end
endmodule
