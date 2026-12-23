package hp;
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
endpackage
typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
module child import hp::*; #(parameter geom_t BASE = '{width: 1 ? 'sd12 : 'sd3, depth: 9})(output logic [31:0] o);
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child  u1(.o(o));
  assign p = 0;
endmodule
