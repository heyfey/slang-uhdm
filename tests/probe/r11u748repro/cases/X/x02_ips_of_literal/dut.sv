package p;
  parameter logic [159:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 80'({48'h1111_2222_3333, 24'h444444})};
endpackage
module c #(parameter logic [15:0] D = '0) (output logic [15:0] o);
  assign o = D;
endmodule
module m #(parameter logic [159:0] R = '0) (output logic [15:0] o);
  for (genvar k = 1; k < 2; k++) begin : g
    c #(.D(R[k*8 +: 16])) u (.o);
  end
endmodule
module dut (output logic [15:0] o);
  m #(.R(160'h1234)) um (.o);
endmodule
