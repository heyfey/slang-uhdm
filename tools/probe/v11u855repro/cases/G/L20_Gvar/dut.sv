module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 8'hxF;
    logic signed [7:0] v2 = 8'hxF;
    bit [7:0] v3 = 8'hxF;
    int v4 = 8'hxF;
    integer v5 = 8'hxF;
    st_t v6 = 8'hxF;
    real v7 = 8'hxF;
    logic [39:0] v9 = 8'hxF;
  end
endmodule
