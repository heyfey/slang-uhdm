module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'z;
    logic signed [7:0] v2 = 'z;
    bit [7:0] v3 = 'z;
    int v4 = 'z;
    integer v5 = 'z;
    st_t v6 = 'z;
    real v7 = 'z;
    logic [39:0] v9 = 'z;
  end
endmodule
