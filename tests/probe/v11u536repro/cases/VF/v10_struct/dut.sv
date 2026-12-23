module top(input logic [2:0] a, output logic [2:0] y);
  typedef struct packed { logic [1:0] p; logic q; } s_t;
  function automatic s_t f(s_t x);
    localparam s_t K = '{p: 2'b01, q: 1'b1};
    s_t r;
    r = x ^ K;
    return r;
  endfunction
  assign y = f(a);
endmodule
