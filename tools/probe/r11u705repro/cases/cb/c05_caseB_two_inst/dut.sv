package q;
  typedef struct packed {
    int unsigned W;
    logic [3:0][31:0] L;
  } ucfg_t;
  typedef struct packed { int unsigned W; logic F; } cfg_t;
  function automatic cfg_t mk(ucfg_t c);
    cfg_t r;
    r.W = c.W;
    r.F = (c.L > 0);
    return r;
  endfunction
  localparam ucfg_t B = '{W: unsigned'(16), L: 128'(5)};
  localparam cfg_t D = '{W: 16, F: 1'b1};
endpackage
module m #(parameter q::cfg_t C = q::mk(q::B)) (input logic a, output logic [15:0] o);
  localparam type it_t = struct packed { logic [C.W-1:0] A; logic [C.W-1:0] Z; };
  localparam it_t P = '{A: C.W'(5) | C.W'(2), Z: C.W'(4) | C.W'(1)};
  assign o = a ? P.A : P.Z;
endmodule
module top (input logic a, output logic [15:0] o, output logic [15:0] o2);
  m u1(.a(a), .o(o));
  m u2(.a(a), .o(o2));
endmodule
