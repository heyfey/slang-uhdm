package p;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } r_t;
  typedef struct packed { logic [99:0] w; int i; logic l; logic [32:0] c; logic [63:0] d; logic [64:0] e; logic signed [7:0] s; e_t n; r_t r; } w_t;
  parameter w_t WW [2] = '{'{w: 100'h5, i: -3, l: 1'b1, c: 33'h1_0000_0001, d: 64'hFFFF_FFFF_FFFF_FFFF, e: 65'h1_0000_0000_0000_0000, s: -8'sd2, n: E2, r: '{x: 4'h1, y: 4'h2}},
                           '{w: 'h7, i: 5, l: 1, c: 7, d: 'd9, e: 'b11, s: 3, n: E1, r: 8'h34}};
endpackage
module dut #(parameter p::w_t X [2] = p::WW) (output [3:0] o);
  assign o = X[0].r.x;
endmodule
