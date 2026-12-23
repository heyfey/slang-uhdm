program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i[0] ? i : 4'd0;
endprogram
