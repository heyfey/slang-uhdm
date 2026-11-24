module top(input logic [1:0] sel, output int o);
  typedef int a_t [3];
  typedef a_t b_t;
  function automatic int f(input logic [1:0] s);
    b_t x;
    x[0] = 7; x[1] = 8; x[2] = 9;
    return x[s];
  endfunction
  assign o = f(sel);
endmodule
