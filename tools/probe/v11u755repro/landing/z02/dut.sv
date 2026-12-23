package lp_pkg;
  localparam bit PK_AND = 1'b1 && 1'b0;
endpackage
module cell_m #(
  parameter bit SW_READABLE = 1,
  parameter bit SW_WRITABLE = 1,
  parameter int WIDTH       = 8,
  parameter int MODE        = 2
) (input logic [WIDTH-1:0] d, output logic [WIDTH-1:0] q);
  localparam bit         RD_UPD  = SW_READABLE && (MODE != 0);
  localparam bit         WR_UPD  = SW_WRITABLE || (MODE == 3);
  localparam bit         CMP     = MODE == 2;
  localparam bit         NOTL    = !SW_READABLE;
  localparam bit         TERN    = SW_READABLE ? (MODE != 0) : 1'b0;
  localparam logic [3:0] WIDE    = SW_READABLE && SW_WRITABLE;
  localparam int         INTL    = (WIDTH > 4) || SW_WRITABLE;
  localparam             UNTY    = SW_READABLE && SW_WRITABLE;
  localparam bit         BITAND  = SW_READABLE & SW_WRITABLE;
  localparam bit         THREE   = SW_READABLE && SW_WRITABLE && (WIDTH == 8);
  localparam bit         MIXED   = (SW_READABLE || SW_WRITABLE) && !CMP;
  localparam bit         FROMPK  = lp_pkg::PK_AND || SW_READABLE;
  assign q = (RD_UPD || WR_UPD) ? d : '0;
endmodule
module top (input logic [7:0] d, output logic [7:0] q0, output logic [3:0] q1, output logic [7:0] q2);
  cell_m                                   u0 (.d, .q(q0));
  cell_m #(.SW_READABLE(0), .WIDTH(4))     u1 (.d(d[3:0]), .q(q1));
  cell_m #(.MODE(0), .SW_WRITABLE(1'b0))   u2 (.d, .q(q2));
endmodule
