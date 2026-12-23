typedef struct packed { logic [3:0] a; logic [2:0] b; } s_t;
module sub #(parameter type T = s_t) (input logic [6:0] a, output T y);
  function automatic T f(logic [6:0] v); return v; endfunction
  assign y = f(a);
endmodule
module dut(input logic [6:0] a, output s_t y0);
  sub u0(.a(a), .y(y0));
endmodule
