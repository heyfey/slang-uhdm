package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c #(parameter logic [159:0] D = '0) (output logic [159:0] o);
  assign o = D;
endmodule
module dut import p::*; (output logic [159:0] o, output logic [159:0] o2, output logic [159:0] o3);
  c #(.D(X)) u (.o);
  c #(.D(X)) u2 (.o(o2));
  c #(.D(X)) u3 (.o(o3));
endmodule
