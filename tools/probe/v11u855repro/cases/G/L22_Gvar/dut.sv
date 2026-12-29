module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'bx1;
    logic signed [7:0] v2 = 'bx1;
    bit [7:0] v3 = 'bx1;
    int v4 = 'bx1;
    integer v5 = 'bx1;
    st_t v6 = 'bx1;
    real v7 = 'bx1;
    logic [39:0] v9 = 'bx1;
  end
endmodule
