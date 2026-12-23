package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c import p::*; (output logic [159:0] o);
  assign o = X;
endmodule
module dut import p::*; (output logic [159:0] o, output logic [159:0] o2);
  assign o2 = X;
  c u (.o);
endmodule
