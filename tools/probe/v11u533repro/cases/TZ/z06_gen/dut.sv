module top();
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam logic [7:0] A = '0;
  generate if (1) begin : g
    localparam logic [7:0] B = '0;
    localparam s_t S = '{a: A, b: B};
    s_t v;
    assign v = S;
  end endgenerate
endmodule
