module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 4'shA;
    logic signed [7:0] v2 = 4'shA;
    bit [7:0] v3 = 4'shA;
    int v4 = 4'shA;
    integer v5 = 4'shA;
    st_t v6 = 4'shA;
    real v7 = 4'shA;
    logic [39:0] v9 = 4'shA;
  end
endmodule
