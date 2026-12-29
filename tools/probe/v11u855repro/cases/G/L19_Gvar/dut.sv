module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'sb1010;
    logic signed [7:0] v2 = 'sb1010;
    bit [7:0] v3 = 'sb1010;
    int v4 = 'sb1010;
    integer v5 = 'sb1010;
    st_t v6 = 'sb1010;
    real v7 = 'sb1010;
    logic [39:0] v9 = 'sb1010;
  end
endmodule
