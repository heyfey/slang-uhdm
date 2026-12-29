module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    logic [7:0] v1 = "hi";
    logic signed [7:0] v2 = "hi";
    bit [7:0] v3 = "hi";
    int v4 = "hi";
    integer v5 = "hi";
    st_t v6 = "hi";
    string v8 = "hi";
    logic [39:0] v9 = "hi";
  end
endmodule
