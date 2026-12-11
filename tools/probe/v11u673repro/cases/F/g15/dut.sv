module top;
  typedef struct {int a;} u1_t;
  typedef struct packed {logic [31:0] a;} p1_t;
  int r;
  initial begin
    r = 0;
    if (type(u1_t) == type(p1_t)) r = 1;
  end
endmodule
