module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'x;
    logic signed [7:0] v2 = 'x;
    bit [7:0] v3 = 'x;
    int v4 = 'x;
    integer v5 = 'x;
    st_t v6 = 'x;
    real v7 = 'x;
    logic [39:0] v9 = 'x;
  end
endmodule
