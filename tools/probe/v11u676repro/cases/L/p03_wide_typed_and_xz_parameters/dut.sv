module top (output logic [35:0] o0, output logic [3:0] o1, output logic [3:0] o2, output logic [3:0] o3, output logic [39:0] o4, output logic [3:0] o5);
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  typedef enum logic [7:0] { A = 8'h3c, B = 8'hc3 } en_t;
  localparam [99:0] W = 100'h9_8765_4321_0fed_cba9_8765_4321;
  localparam [10:0] X = 11'b1x1z0011101;
  localparam e_t E = 6'h2a;
  localparam en_t N = B;
  assign o0 = W[99:64];
  assign o1 = X[10:7];
  assign o2 = E[3:0];
  assign o3 = N[7:4];
  assign o4 = W[39:0];
  assign o5 = E.c;
endmodule
