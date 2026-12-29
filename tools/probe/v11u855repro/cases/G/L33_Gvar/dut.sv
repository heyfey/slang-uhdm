module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 8'sb11110000;
    logic signed [7:0] v2 = 8'sb11110000;
    bit [7:0] v3 = 8'sb11110000;
    int v4 = 8'sb11110000;
    integer v5 = 8'sb11110000;
    st_t v6 = 8'sb11110000;
    real v7 = 8'sb11110000;
    logic [39:0] v9 = 8'sb11110000;
  end
endmodule
