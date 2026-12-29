module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'b1z;
    logic signed [7:0] v2 = 'b1z;
    bit [7:0] v3 = 'b1z;
    int v4 = 'b1z;
    integer v5 = 'b1z;
    st_t v6 = 'b1z;
    real v7 = 'b1z;
    logic [39:0] v9 = 'b1z;
  end
endmodule
