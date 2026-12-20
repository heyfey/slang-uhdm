package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c #(parameter logic [159:0] D = '0) (output logic [159:0] o);
  assign o = D;
endmodule
module dut (output logic [159:0] o, output logic [159:0] o2);
  c #(.D(p::X)) u (.o);
  c #(.D(p::X)) u2 (.o(o2));
endmodule
