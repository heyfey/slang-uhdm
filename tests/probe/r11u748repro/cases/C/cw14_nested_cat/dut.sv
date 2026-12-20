package p;
  parameter logic [159:0] X = {80'({{40'h01_2345_6789, 8'hAB}, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module dut import p::*; (output logic [159:0] o);
  assign o = X;
endmodule
