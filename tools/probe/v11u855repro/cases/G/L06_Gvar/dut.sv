module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 4'hA;
    logic signed [7:0] v2 = 4'hA;
    bit [7:0] v3 = 4'hA;
    int v4 = 4'hA;
    integer v5 = 4'hA;
    st_t v6 = 4'hA;
    real v7 = 4'hA;
    logic [39:0] v9 = 4'hA;
  end
endmodule
