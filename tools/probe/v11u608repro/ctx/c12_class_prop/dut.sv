module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  class c;
    a_t [1:0] p;
  endclass
  c x;
  initial begin x = new; x.p = 16'h1234; end
endmodule
