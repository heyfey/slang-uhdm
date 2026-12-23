module top();
  localparam P = 4;
  localparam logic [7:0] M = 8'h5a;
  typedef enum logic [1:0] {RA, RB, RC, RD} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [11:0] w_t;
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f(input int v); return (v > 3) ? 3 : (v > 1) ? 2 : $clog2(v); endfunction
  localparam A0 = f(5), A1 = f(2), A2 = f(1);
endmodule
