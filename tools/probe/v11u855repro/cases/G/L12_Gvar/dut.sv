module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'hA5;
    logic signed [7:0] v2 = 'hA5;
    bit [7:0] v3 = 'hA5;
    int v4 = 'hA5;
    integer v5 = 'hA5;
    st_t v6 = 'hA5;
    real v7 = 'hA5;
    logic [39:0] v9 = 'hA5;
  end
endmodule
