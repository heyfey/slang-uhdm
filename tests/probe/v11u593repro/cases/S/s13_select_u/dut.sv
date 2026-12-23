program prg #(parameter int B = 1) (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] m [2];
  assign m[0] = i;
  assign m[1][B+:2] = i[3:2];
  assign o[B+:2] = m[0][1:0];
endprogram
