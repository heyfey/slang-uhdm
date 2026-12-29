module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = -3;
    logic signed [7:0] v2 = -3;
    bit [7:0] v3 = -3;
    int v4 = -3;
    integer v5 = -3;
    st_t v6 = -3;
    real v7 = -3;
    logic [39:0] v9 = -3;
  end
endmodule
