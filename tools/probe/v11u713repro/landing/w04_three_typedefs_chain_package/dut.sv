package pk;
  typedef logic [15:0] half_t;
  typedef half_t [1:0] full_t;
endpackage
typedef logic [15:0] Path;
typedef Path [3:0] Line;
typedef Line [1:0] Block;
typedef logic [1:0] Idx;
module a_way (input logic [6:0] seed, output Line data, output logic hit);
  assign data = {{9'd0, seed}, {9'd1, seed}, {9'd2, seed}, {9'd3, seed}};
  assign hit = seed[0];
endmodule
module ztop (input logic [6:0] sa, sb, sc, input logic [1:0] addr,
             output Path out0, out1, output logic [2:0] hits, output pk::full_t pf);
  logic [2:0] hitArray;
  Idx ptr [2];
  Line lines [3];
  Block blk [2];
  Path dout [2];
  pk::full_t pfa [2];
  for (genvar i = 0; i < 3; i++) begin : g
    a_way w (.seed(i == 0 ? sa : i == 1 ? sb : sc), .data(lines[i]), .hit(hitArray[i]));
  end
  always_comb begin
    ptr[0] = addr;
    ptr[1] = addr + 2'd1;
    for (int i = 0; i < 2; i++) dout[i] = lines[i][ptr[i]];
  end
  assign blk[0] = {lines[0], lines[1]};
  assign blk[1] = {lines[1], lines[2]};
  assign pfa[0] = {dout[0], dout[1]};
  assign pfa[1] = blk[0][0][1:0];
  assign out0 = dout[0];
  assign out1 = dout[1] ^ blk[1][1][3];
  assign hits = hitArray;
  assign pf = pfa[0] ^ pfa[1];
endmodule
