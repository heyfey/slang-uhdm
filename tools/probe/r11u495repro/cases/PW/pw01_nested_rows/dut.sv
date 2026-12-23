// r11u495 grid PW (pattern element width), cell pw01: a MODULE parameter
// over a three-level packed array set by a nested assignment pattern (the
// ParameterPackedArray shape).  § patternElemWidthByCount495: each row op is
// sized `fullSize / nelem` = 24 / 2 = 12 (Surelog v1.88 8505cd807d), where
// v1.87's `fullSize / innerSize` gave 24 / 4 = 6.
module pw01_nested_rows (output logic [3:0] a, b);
  parameter logic [1:0][2:0][3:0] P = '{'{4'd0, 4'd1, 4'd2}, '{4'd3, 4'd4, 4'd5}};
  assign a = P[0][0];
  assign b = P[1][2];
endmodule
