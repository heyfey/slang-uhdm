program prg (input logic [3:0] i, output logic [3:0] o);
  if (0) begin : g
    assign o = '0;
  end
  assign o = i;
endprogram
