package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [2:0] nib_t;
  typedef nib_t [1:0] pair_t;
  typedef struct packed {
    logic [3:0] pad;
    row_t [0:2] UnitTypes;
    pair_t [1:0] Pairs;
    logic [1:0] cfg;
  } impl_t;
  localparam impl_t IMPL = '{pad: 4'h9,
    UnitTypes: {2'b01, 2'b01, 2'b01, 2'b10, 2'b10, 2'b10, 2'b11, 2'b00, 2'b01},
    Pairs: {3'd1, 3'd2, 3'd3, 3'd4}, cfg: 2'b11};
  localparam impl_t ALT = '{pad: 4'h1, UnitTypes: '0, Pairs: {3'd7, 3'd6, 3'd5, 3'd4}, cfg: 2'b00};
endpackage
module leaf #(parameter q2::row_t UT = '0, parameter q2::pair_t PR = '0) (
  input logic [2:0] a, output logic [2:0] o);
  for (genvar f = 0; f < 3; f++) begin : g
    if (UT[f] == 2'b01) begin : keep
      assign o[f] = a[f] ^ PR[0][f];
    end else begin : inv
      assign o[f] = ~a[f];
    end
  end
endmodule
module top (input logic [8:0] a_i, output logic [8:0] o_o, output logic [5:0] p_o, output logic [5:0] r_o);
  for (genvar grp = 0; grp < 3; grp++) begin : gen_grps
    localparam q2::row_t UT = q2::IMPL.UnitTypes[grp];
    localparam q2::pair_t PR = q2::ALT.Pairs[grp % 2];
    leaf #(.UT(UT), .PR(PR)) u (.a(a_i[grp*3+:3]), .o(o_o[grp*3+:3]));
  end
  for (genvar i = 0; i < 2; i++) begin : gen_out
    for (genvar j = 0; j < 1; j++) begin : gen_in
      localparam q2::pair_t P2 = q2::IMPL.Pairs[i];
      assign p_o[i*3+:3] = P2[j];
    end
    localparam logic [5:0] UNT = q2::IMPL.UnitTypes[i];
    assign r_o[i*3+:3] = {UNT[0], UNT[2], UNT[4]};
  end
endmodule
