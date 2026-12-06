program prg (input logic [3:0] i, output logic [3:0] o);
  logic [1:0] a, b;
  assign {a, b} = i;
  assign o = {b, a};
endprogram
