module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 12'b101010101010;
    logic signed [7:0] v2 = 12'b101010101010;
    bit [7:0] v3 = 12'b101010101010;
    int v4 = 12'b101010101010;
    integer v5 = 12'b101010101010;
    st_t v6 = 12'b101010101010;
    real v7 = 12'b101010101010;
    logic [39:0] v9 = 12'b101010101010;
  end
endmodule
