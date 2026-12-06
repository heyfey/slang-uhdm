program prg (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 1; k++) begin : g
    assign o = i;
  end
endprogram
