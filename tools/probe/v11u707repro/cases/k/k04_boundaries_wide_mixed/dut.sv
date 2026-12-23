typedef struct packed { logic [71:0] wide; logic [7:0] m; logic [2:0] c; logic [3:0] q; } s_t;
module top #(parameter bit A = 1'b1, parameter bit B = 1'b0,
             parameter logic [3:0] V = 4'b0110, parameter int N = 9) (output s_t o, o2);
  localparam s_t CFG = '{
    wide: {A && B, A || B, 64'hffff_0000_ffff_0000, N > 3, !A, 4'h9},
    m: {A & B, A | B, A ^ B, ~A, A && B, A || B, 2'b11},
    c: {N > 3 ? 1'b1 : 1'b0, A === B, A !== B},
    q: {V[0] && V[1], V[2] || V[3], N[0], &V[1:0]}
  };
  localparam s_t C2 = '{wide: '0, m: {A && B, A || B}, c: {A, B, A && B, A || B},
                        q: {(A && B) || (N == 9), !(A || B), ^V, ~|V}};
  assign o = CFG;
  assign o2 = C2;
endmodule
