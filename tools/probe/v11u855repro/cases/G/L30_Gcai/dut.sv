module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  if (1) begin : g
    wire [7:0] n1;
    wire signed [7:0] n2;
    wire st_t n6;
    wire [39:0] n9;
    logic [7:0] v1;
    logic signed [7:0] v2;
    bit [7:0] v3;
    int v4;
    integer v5;
    st_t v6;
    real v7;
    logic [39:0] v9;
    assign n1 = 40'h123456789;
    assign n2 = 40'h123456789;
    assign n6 = 40'h123456789;
    assign n9 = 40'h123456789;
    assign v1 = 40'h123456789;
    assign v2 = 40'h123456789;
    assign v3 = 40'h123456789;
    assign v4 = 40'h123456789;
    assign v5 = 40'h123456789;
    assign v6 = 40'h123456789;
    assign v7 = 40'h123456789;
    assign v9 = 40'h123456789;
  end
endmodule
