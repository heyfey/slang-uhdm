typedef struct packed { logic [3:0] a; logic [2:0] b; } s_t;
module dut(input logic [7:0] a, output s_t y);
  function automatic s_t f(input logic [2:0] m);
    s_t s = '0;
    s.b = m;
    return s;
  endfunction
  assign y = f(3'h5);
endmodule
