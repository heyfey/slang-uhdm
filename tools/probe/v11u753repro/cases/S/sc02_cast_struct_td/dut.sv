module top;
  int r;
  initial begin
    typedef struct packed { logic [3:0] a; } s_t;
    s_t s;
    s = s_t'(4'h3);
    r = s.a;
  end
endmodule
