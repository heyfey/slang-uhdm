module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 40'h123456789;
    logic signed [7:0] v2 = 40'h123456789;
    bit [7:0] v3 = 40'h123456789;
    int v4 = 40'h123456789;
    integer v5 = 40'h123456789;
    st_t v6 = 40'h123456789;
    real v7 = 40'h123456789;
    logic [39:0] v9 = 40'h123456789;
  end
endmodule
