module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 2'b10;
    logic signed [7:0] v2 = 2'b10;
    bit [7:0] v3 = 2'b10;
    int v4 = 2'b10;
    integer v5 = 2'b10;
    st_t v6 = 2'b10;
    real v7 = 2'b10;
    logic [39:0] v9 = 2'b10;
  end
endmodule
