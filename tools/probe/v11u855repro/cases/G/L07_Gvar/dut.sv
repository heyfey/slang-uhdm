module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 8'b10100101;
    logic signed [7:0] v2 = 8'b10100101;
    bit [7:0] v3 = 8'b10100101;
    int v4 = 8'b10100101;
    integer v5 = 8'b10100101;
    st_t v6 = 8'b10100101;
    real v7 = 8'b10100101;
    logic [39:0] v9 = 8'b10100101;
  end
endmodule
