typedef enum logic [1:0] { A, B, C } e_t;
module sub #(parameter type T = e_t) (input logic [1:0] a, output T y);
  function automatic T f(logic [1:0] v); return T'(v); endfunction
  assign y = f(a);
endmodule
module dut(input logic [1:0] a, output e_t y0);
  sub u0(.a(a), .y(y0));
endmodule
