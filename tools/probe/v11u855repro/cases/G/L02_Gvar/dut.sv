module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 300;
    logic signed [7:0] v2 = 300;
    bit [7:0] v3 = 300;
    int v4 = 300;
    integer v5 = 300;
    st_t v6 = 300;
    real v7 = 300;
    logic [39:0] v9 = 300;
  end
endmodule
