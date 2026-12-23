package p;
  parameter logic [239:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444}), 80'({40'h55_6666_7777, 32'h8888_9999})};
endpackage
module dut import p::*; (output logic [239:0] o);
  assign o = X;
endmodule
