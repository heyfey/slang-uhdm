package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c2 #(parameter logic [15:0] D = '0) (output logic [15:0] o);
  assign o = D;
endmodule
module m #(parameter logic [159:0] R = '0) (output logic [15:0] o);
  c2 #(.D(R[8 +: 16])) u (.o);
endmodule
module dut (output logic [15:0] o, output logic [15:0] o2, output logic [15:0] o3);
  m #(.R(p::X)) um (.o);
  m #(.R(p::X)) um2 (.o(o2));
  m #(.R(p::X)) um3 (.o(o3));
endmodule
