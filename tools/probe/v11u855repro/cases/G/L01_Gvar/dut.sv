module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 5;
    logic signed [7:0] v2 = 5;
    bit [7:0] v3 = 5;
    int v4 = 5;
    integer v5 = 5;
    st_t v6 = 5;
    real v7 = 5;
    logic [39:0] v9 = 5;
  end
endmodule
