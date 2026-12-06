program prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] t;
  initial t = 0;
  assign o = i;
  wire [3:0] n = i;
  final $display(t);
  assign t = n;
endprogram
