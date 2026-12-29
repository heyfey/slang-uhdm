module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 10ns;
    logic signed [7:0] v2 = 10ns;
    bit [7:0] v3 = 10ns;
    int v4 = 10ns;
    integer v5 = 10ns;
    st_t v6 = 10ns;
    real v7 = 10ns;
    logic [39:0] v9 = 10ns;
  end
endmodule
