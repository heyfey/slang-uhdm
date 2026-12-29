module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 4'b1x0z;
    logic signed [7:0] v2 = 4'b1x0z;
    bit [7:0] v3 = 4'b1x0z;
    int v4 = 4'b1x0z;
    integer v5 = 4'b1x0z;
    st_t v6 = 4'b1x0z;
    real v7 = 4'b1x0z;
    logic [39:0] v9 = 4'b1x0z;
  end
endmodule
