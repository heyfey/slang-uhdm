package p;
  parameter logic [127:0] X = {64'({48'h0123_4567_89AB, 24'hCDEF01}), 64'({48'h1111_2222_3333, 24'h444444})};
endpackage
module dut import p::*; (output logic [127:0] o);
  assign o = X;
endmodule
