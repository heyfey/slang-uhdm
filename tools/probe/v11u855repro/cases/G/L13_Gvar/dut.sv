module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 'b101;
    logic signed [7:0] v2 = 'b101;
    bit [7:0] v3 = 'b101;
    int v4 = 'b101;
    integer v5 = 'b101;
    st_t v6 = 'b101;
    real v7 = 'b101;
    logic [39:0] v9 = 'b101;
  end
endmodule
