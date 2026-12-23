package p;
  parameter logic [159:0] X = {80'({40'h01_2345_6789, 24'hCDEF01}), 80'({40'h11_1122_2233, 24'h444444})};
endpackage
module dut import p::*; (output logic [159:0] o);
  assign o = X;
endmodule
