module top(input logic [3:0] a, input logic [3:0] b);
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  s_t s;
  int r;
  function automatic logic [7:0] fn();
    return 8'h0;
  endfunction
  initial begin
    r = 0;
    if (type(a + b) == type(logic [3:0])) r = 1;
    if (type(a[1:0]) == type(logic [1:0])) r = 2;
    if (type(1) == type(int)) r = 3;
    if (type(1.0) == type(real)) r = 4;
    if (type(s.f) == type(logic [3:0])) r = 5;
    if (type(fn()) == type(logic [7:0])) r = 6;
    if (type(4'd3) == type(logic [3:0])) r = 7;
  end
endmodule
