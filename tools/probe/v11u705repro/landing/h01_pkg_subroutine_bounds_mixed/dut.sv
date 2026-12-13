package p;
  parameter int N = 2;
  parameter int M = 3;
  localparam int L = 4;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [1:0] v_t;
  function automatic s_t [N-1:0] pack2(logic [3:0] x);
    s_t [N-1:0] acc;
    e_t [M-1:0] en;
    v_t [N-1:0] vv;
    logic [N-1:0][M-1:0] two;
    s_t [0:N-1] asc;
    s_t [N:1] off;
    s_t [L-1:0] big;
    acc = x;
    en = '0;
    vv = x;
    two = '0;
    asc = x;
    off = x;
    big = {x, x};
    if (x[0]) acc[0].a = 1'b1;
    else acc[N-1].b = vv[0][0] ^ two[0][0] ^ asc[0].a ^ off[1].b ^ big[0].a ^ (en[0] == E1);
    return acc;
  endfunction
  function automatic logic [N+M-1:0] wide(s_t [N-1:0] f, input e_t [M-1:0] g);
    return {f, g};
  endfunction
  task automatic tk(input s_t [N-1:0] ti, output s_t [N-1:0] to);
    s_t [N-1:0] tmp;
    tmp = ti;
    to = tmp;
  endtask
  function automatic s_t [1:0][N-1:0] deep(logic [3:0] x);
    for (int i = 0; i < 2; i++) begin
      s_t [N-1:0] blk;
      blk = pack2(x);
      deep[i] = blk;
    end
  endfunction
endpackage
module ch (input logic [3:0] i, output logic [3:0] o, output logic [7:0] w);
  p::s_t [p::N-1:0] r;
  always_comb p::tk(p::pack2(i), r);
  assign o = r;
  assign w = {p::deep(i)} ^ 8'(p::wide(r, '0));
endmodule
module top (input logic [3:0] i, output logic [3:0] o [3], output logic [7:0] w [3]);
  ch c0 (.i(i), .o(o[0]), .w(w[0]));
  for (genvar g = 1; g < 3; g++) begin : gl
    ch c (.i(i ^ 4'(g)), .o(o[g]), .w(w[g]));
  end
endmodule
