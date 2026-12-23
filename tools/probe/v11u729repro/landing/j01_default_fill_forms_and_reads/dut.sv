module dut #(
  parameter int unsigned IdWidth = 3,
  parameter int unsigned NumUniq = 4,
  parameter int unsigned MapEntries = 2,
  parameter int unsigned A [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}},
  parameter int unsigned B [MapEntries-1:0][0:1] = '{default: 0},
  parameter int unsigned C [MapEntries-1:0][0:1] = '{default: '{default: 0}},
  parameter int unsigned D [MapEntries-1:0][0:1] = '{default: 32'd3},
  parameter int unsigned E [0:MapEntries-1][2] = '{default: 1},
  parameter int F [MapEntries][2] = '{default: 2},
  parameter logic [7:0] G [MapEntries-1:0][0:1] = '{default: 8'h5},
  parameter int unsigned H [MapEntries-1:0][0:1] = '{'{4, 1}, '{6, 2}}
) (input logic [IdWidth-1:0] id_i, output logic [3:0] s [9], output logic [31:0] w [4]);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**IdWidth-1:0] map_t;
  function automatic map_t build(input int unsigned sel);
    map_t ret = '0;
    for (int unsigned i = 0; i < 2**IdWidth; ++i)
      ret[i] = (i + 1) % NumUniq;
    for (int unsigned i = 0; i < MapEntries; ++i) begin
      case (sel)
        0: ret[A[i][0]] = A[i][1];
        1: ret[B[i][0]] = B[i][1];
        2: ret[C[i][0]] = C[i][1];
        3: ret[D[i][0]] = D[i][1];
        4: ret[E[i][0]] = E[i][1];
        5: ret[F[i][0]] = F[i][1];
        6: ret[G[i][0]] = G[i][1];
        default: ret[H[i][0]] = H[i][1];
      endcase
    end
    return ret;
  endfunction
  localparam map_t TA = build(0);
  localparam map_t TB = build(1);
  localparam map_t TC = build(2);
  localparam map_t TD = build(3);
  localparam map_t TE = build(4);
  localparam map_t TF = build(5);
  localparam map_t TG = build(6);
  localparam map_t TH = build(7);
  assign s[0] = TA[id_i];
  assign s[1] = TB[id_i];
  assign s[2] = TC[id_i];
  assign s[3] = TD[id_i];
  assign s[4] = TE[id_i];
  assign s[5] = TF[id_i];
  assign s[6] = TG[id_i];
  assign s[7] = TH[id_i];
  assign s[8] = TA[3];
  assign w[0] = A[0][1];
  assign w[1] = H[1][0];
  assign w[2] = D[id_i[0]][1];
  assign w[3] = E[1][0];
endmodule
