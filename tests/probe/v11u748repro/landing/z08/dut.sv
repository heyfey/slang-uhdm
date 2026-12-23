package p_pkg;
  typedef struct packed {
    logic [5:0] off;
    logic [5:0] sz;
  } part_t;
  parameter part_t PartDef = '{off: 6'd0, sz: 6'd1};
  parameter part_t [2:0] Parts = '{
    '{off: 6'd5, sz: 6'd2},
    '{off: 6'd2, sz: 6'd3},
    '{off: 6'd0, sz: 6'd2}
  };
endpackage
module leaf
  import p_pkg::*;
#(
  parameter part_t Info = PartDef,
  parameter logic [Info.sz*8-1:0] Dflt = '0
) (
  input  logic [Info.sz*8-1:0] i,
  output logic [Info.sz*8-1:0] o
);
  assign o = i ^ Dflt;
endmodule
module mid
  import p_pkg::*;
(
  input  logic [55:0] i,
  output logic [55:0] o
);
  localparam logic [55:0] Wide = 56'h12_3456_789A_BCDE;
  leaf #(.Info(Parts[0]), .Dflt(Wide[Parts[0].off*8 +: Parts[0].sz*8])) u0 (
    .i(i[Parts[0].off*8 +: Parts[0].sz*8]), .o(o[Parts[0].off*8 +: Parts[0].sz*8]));
  leaf #(.Info(Parts[1]), .Dflt(Wide[Parts[1].off*8 +: Parts[1].sz*8])) u1 (
    .i(i[Parts[1].off*8 +: Parts[1].sz*8]), .o(o[Parts[1].off*8 +: Parts[1].sz*8]));
  leaf #(.Info(Parts[2])) u2 (
    .i(i[Parts[2].off*8 +: Parts[2].sz*8]), .o(o[Parts[2].off*8 +: Parts[2].sz*8]));
endmodule
module top (input logic [55:0] i, output logic [55:0] o);
  mid u_m (.i, .o);
endmodule
