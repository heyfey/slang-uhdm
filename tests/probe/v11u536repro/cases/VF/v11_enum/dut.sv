module top(input logic [1:0] a, output logic [1:0] y);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  function automatic st_t f(st_t x);
    localparam st_t S = RUN;
    st_t r;
    r = (x == S) ? DONE : IDLE;
    return r;
  endfunction
  assign y = f(st_t'(a));
endmodule
