package p;
  parameter logic [47:0] Y = 48'h0123_4567_89AB;
  parameter logic [159:0] X = {80'({Y, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module dut import p::*; (output logic [159:0] o);
  assign o = X;
endmodule
