module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  if (1) begin : g
    typedef s_t a_t;
    a_t [1:0] x;
    assign x = 16'h1234;
  end
endmodule
