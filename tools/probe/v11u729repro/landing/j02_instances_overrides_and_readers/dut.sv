module remap #(
  parameter int unsigned IdWidth    = 4,
  parameter int unsigned NumUniq    = 4,
  parameter int unsigned BaseOffset = 4,
  parameter int unsigned MapEntries = 2,
  parameter int unsigned IdMap [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}}
) (input logic [IdWidth-1:0] id_i, output logic [3:0] sel_o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**IdWidth-1:0] map_t;
  function automatic map_t build_map();
    map_t ret = '0;
    for (int unsigned i = 0; i < 2**IdWidth; ++i)
      ret[i] = (i + BaseOffset) % NumUniq;
    for (int unsigned i = 0; i < MapEntries; ++i)
      ret[IdMap[i][0]] = IdMap[i][1];
    return ret;
  endfunction
  localparam map_t IdTable = build_map();
  assign sel_o = IdTable[id_i];
endmodule
module rd_ca #(parameter int unsigned MapEntries = 2,
               parameter int unsigned IdMap [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}})
  (output logic [31:0] o);
  assign o = IdMap[0][1];
endmodule
module rd_proc #(parameter int unsigned MapEntries = 2,
                 parameter int unsigned IdMap [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}})
  (output logic [31:0] o);
  always_comb o = IdMap[1][0];
endmodule
module rd_none #(parameter int unsigned MapEntries = 2,
                 parameter int unsigned IdMap [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}})
  (output logic [31:0] o);
  assign o = MapEntries;
endmodule
module dut (input logic [3:0] id_i, output logic [3:0] s [7], output logic [31:0] w [6]);
  remap i0 (.id_i(id_i), .sel_o(s[0]));
  remap #(.IdMap('{'{5, 1}, '{9, 2}})) i1 (.id_i(id_i), .sel_o(s[1]));
  remap #(.MapEntries(3), .IdMap('{'{5, 1}, '{9, 2}, '{11, 3}})) i2 (.id_i(id_i), .sel_o(s[2]));
  remap #(.MapEntries(3)) i3 (.id_i(id_i), .sel_o(s[3]));
  remap #(.IdMap('{'{32'd5, 32'd1}, '{32'd9, 32'd2}})) i4 (.id_i(id_i), .sel_o(s[4]));
  remap #(.IdMap('{default: 7})) i5 (.id_i(id_i), .sel_o(s[5]));
  if (1) begin : g
    remap #(.IdMap('{'{5, 1}, '{9, 2}})) i6 (.id_i(id_i), .sel_o(s[6]));
  end
  rd_ca c0 (.o(w[0]));
  rd_ca #(.IdMap('{'{5, 1}, '{9, 2}})) c1 (.o(w[1]));
  rd_proc p0 (.o(w[2]));
  rd_proc #(.IdMap('{'{5, 1}, '{9, 2}})) p1 (.o(w[3]));
  rd_none n0 (.o(w[4]));
  rd_none #(.IdMap('{'{5, 1}, '{9, 2}})) n1 (.o(w[5]));
endmodule
