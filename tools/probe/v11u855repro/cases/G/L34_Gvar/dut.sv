module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 16'hFFFF;
    logic signed [7:0] v2 = 16'hFFFF;
    bit [7:0] v3 = 16'hFFFF;
    int v4 = 16'hFFFF;
    integer v5 = 16'hFFFF;
    st_t v6 = 16'hFFFF;
    real v7 = 16'hFFFF;
    logic [39:0] v9 = 16'hFFFF;
  end
endmodule
