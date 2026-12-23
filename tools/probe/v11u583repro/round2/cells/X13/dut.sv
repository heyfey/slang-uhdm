package cfgpkg;
  typedef enum int unsigned {EA = 3, EB = 12} e_t;
  typedef int unsigned u_t;
  typedef logic [7:0] b8_t;
  localparam int PI = 12;
  localparam logic [7:0] PL = 8'd12;
  localparam int signed PS = -12;
  localparam e_t PE = EB;
  localparam real PR = 12.0;
  localparam logic [15:0] PV = 16'h0C0C;
  localparam u_t PU = 12;
  typedef struct packed { int unsigned a; int unsigned b; } ab_t;
  localparam ab_t PAB = '{a: 12, b: 3};
  function automatic int unsigned fn(int unsigned x); return x + 1; endfunction
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: (1 << EA) | (1 << EB), depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
