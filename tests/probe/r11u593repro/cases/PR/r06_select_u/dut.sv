program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = {2'b0, i[1:0]};
endprogram
