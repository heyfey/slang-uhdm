program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = $clog2(i);
endprogram
