package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module dut import p::*; (output logic [7:0] o);
  assign o = 8'd0;
endmodule
