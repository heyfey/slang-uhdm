module top();
  localparam P = 4;
  localparam logic [7:0] M = 8'h5a;
  typedef enum logic [1:0] {RA, RB, RC, RD} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [11:0] w_t;
  function automatic int g(input int v); return v + 1; endfunction
  function automatic bit [3:0] f(input int v); return (v > 3) ? 4'd7 : 4'd2; endfunction
  localparam A0 = f(5), A1 = f(1);
endmodule
