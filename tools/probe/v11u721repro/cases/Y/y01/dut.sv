module tbl (input logic sel, output logic [3:0] a, b, c, d);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  parameter pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  parameter pair_t UPD [1:0] = '{'{x: 4'd13, y: 4'd14}, '{x: 4'd15, y: 4'd0}};
  localparam pair_t TBL [2] = '{0: '{x: 4'd1, y: 4'd2}, 1: '{x: 4'd3, y: 4'd4}};
  localparam pair_t [1:0] RLY = PKD;
  assign a = PKD[sel].x;
  assign b = UPD[sel].y;
  assign c = TBL[sel].x;
  assign d = RLY[sel].y;
endmodule
module top (input logic sel, output logic [3:0] o [5][4]);
  tbl u0 (.sel(sel), .a(o[0][0]), .b(o[0][1]), .c(o[0][2]), .d(o[0][3]));
  tbl u1 (.sel(sel), .a(o[1][0]), .b(o[1][1]), .c(o[1][2]), .d(o[1][3]));
  tbl #(.PKD(16'h1234)) u2 (.sel(sel), .a(o[2][0]), .b(o[2][1]), .c(o[2][2]), .d(o[2][3]));
  tbl #(.PKD('{'{x: 4'd5, y: 4'd6}, '{x: 4'd7, y: 4'd8}}),
        .UPD('{'{x: 4'd1, y: 4'd1}, '{x: 4'd2, y: 4'd2}})) u3
      (.sel(sel), .a(o[3][0]), .b(o[3][1]), .c(o[3][2]), .d(o[3][3]));
  for (genvar k = 0; k < 1; k++) begin : g
    tbl u4 (.sel(sel), .a(o[4][0]), .b(o[4][1]), .c(o[4][2]), .d(o[4][3]));
  end
endmodule
