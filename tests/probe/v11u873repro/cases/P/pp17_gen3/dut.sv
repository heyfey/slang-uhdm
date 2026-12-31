typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input s_t [1:0] a;
endmodule
module top;
  s_t [1:0] a [3];
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.a(a[i]));
  end
endmodule
