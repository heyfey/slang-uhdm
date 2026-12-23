typedef struct packed { logic [3:0] a; logic b; logic [7:0] c; } s_t;
module top (input logic [3:0] x, output s_t y);
  s_t v;
  always_comb begin
    v = '{a: x, b: '0, c: '0};
    y = v;
  end
endmodule
