module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 1.5;
    logic signed [7:0] v2 = 1.5;
    bit [7:0] v3 = 1.5;
    int v4 = 1.5;
    integer v5 = 1.5;
    st_t v6 = 1.5;
    real v7 = 1.5;
    logic [39:0] v9 = 1.5;
  end
endmodule
