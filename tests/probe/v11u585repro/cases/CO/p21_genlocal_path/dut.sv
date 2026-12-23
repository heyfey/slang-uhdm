module top(input logic [7:0] x, output logic [3:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t st;
  assign st = x;
  if (1) begin : g
    wire [3:0] t;
    assign t = 4'(st.a);
  end
  assign q = g.t;
endmodule
