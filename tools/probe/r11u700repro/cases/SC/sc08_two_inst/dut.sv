package q;
  typedef struct packed { int unsigned W; int unsigned N; } ucfg_t;
  typedef struct packed { int unsigned W; logic F; } cfg_t;
  function automatic cfg_t mk(ucfg_t c);
    cfg_t r;
    r.W = c.W;
    r.F = (c.N > 0);
    return r;
  endfunction
  localparam ucfg_t B = '{W: 8, N: 2};
endpackage
module top #(parameter q::cfg_t C = q::mk(q::B)) (input logic a, output logic [7:0] o);
  localparam type it_t = struct packed { logic [C.W-1:0] A; };
  localparam it_t P = '{A: (C.W'(1) << 2) | C.W'(2)};
  assign o = a ? P.A : 8'd0;
endmodule
module wrap (input logic a, output logic [7:0] o1, o2);
  top u1 (.a(a), .o(o1));
  top u2 (.a(a), .o(o2));
endmodule
