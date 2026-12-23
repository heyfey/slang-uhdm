package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c import p::*; #(parameter int W = 160) (output logic [W-1:0] o);
  assign o = X;
endmodule
module dut (output logic [159:0] o);
  c u (.o);
  c u_2 ();
  c u_3 ();
endmodule
