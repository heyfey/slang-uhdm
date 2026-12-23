module top();
  localparam P = 4;
  localparam logic [7:0] M = 8'h5a;
  typedef enum logic [1:0] {RA, RB, RC, RD} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [11:0] w_t;
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f(input logic [7:0] v); return (v[3:0] == 4'h5) ? 1 : 2; endfunction
  localparam A0 = f(8'h15), A1 = f(8'h0);
endmodule
