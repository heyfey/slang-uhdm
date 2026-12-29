module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = 12'hABC;
    logic signed [7:0] v2 = 12'hABC;
    bit [7:0] v3 = 12'hABC;
    int v4 = 12'hABC;
    integer v5 = 12'hABC;
    st_t v6 = 12'hABC;
    real v7 = 12'hABC;
    logic [39:0] v9 = 12'hABC;
  end
endmodule
