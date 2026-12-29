module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'o17;
    logic signed [7:0] v2 = 'o17;
    bit [7:0] v3 = 'o17;
    int v4 = 'o17;
    integer v5 = 'o17;
    st_t v6 = 'o17;
    real v7 = 'o17;
    logic [39:0] v9 = 'o17;
  end
endmodule
