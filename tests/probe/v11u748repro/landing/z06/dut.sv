package cfg_pkg;
  typedef enum logic [1:0] { Plain, Held, Off } kind_e;
  typedef struct packed {
    logic [7:0] base;
    kind_e      kind;
    logic [7:0] len;
  } slot_t;
  parameter slot_t SlotDefault = '{base: 8'd0, kind: Plain, len: 8'd1};
  parameter int NSlot = 4;
  parameter logic [127:0] SeedTop = {64'h0123_4567_89AB_CDEF, 64'hFEDC_BA98_7654_3210};
  parameter slot_t [NSlot-1:0] Slots = '{
    '{base: 8'd5, kind: Held,  len: 8'd3},
    '{base: 8'd3, kind: Plain, len: 8'd2},
    '{base: 8'd1, kind: Held,  len: 8'd2},
    '{base: 8'd0, kind: Plain, len: 8'd1}
  };
endpackage
module holder
  import cfg_pkg::*;
#(
  parameter slot_t S = SlotDefault,
  parameter logic [S.len*8-1:0] Init = '0
) (
  input  logic               en,
  input  logic [S.len*8-1:0] d,
  output logic [S.len*8-1:0] q
);
  assign q = en ? d : Init;
endmodule
module bank
  import cfg_pkg::*;
#(
  parameter logic [127:0] Seed = '0
) (
  input  logic        en,
  input  logic [63:0] d,
  output logic [63:0] q
);
  for (genvar i = 0; i < NSlot; i++) begin : g_slot
    if (Slots[i].kind == Plain) begin : g_plain
      assign q[Slots[i].base*8 +: Slots[i].len*8] = d[Slots[i].base*8 +: Slots[i].len*8];
    end else if (Slots[i].kind == Held) begin : g_held
      holder #(
        .S(Slots[i]),
        .Init(Seed[Slots[i].base*8 +: Slots[i].len*8])
      ) u_h (
        .en,
        .d(d[Slots[i].base*8 +: Slots[i].len*8]),
        .q(q[Slots[i].base*8 +: Slots[i].len*8])
      );
    end
  end
endmodule
module top (
  input  logic        en,
  input  logic [63:0] d,
  output logic [63:0] q0,
  output logic [63:0] q1
);
  bank #(.Seed(cfg_pkg::SeedTop)) u_a (.en, .d, .q(q0));
  bank u_b (.en, .d, .q(q1));
endmodule
