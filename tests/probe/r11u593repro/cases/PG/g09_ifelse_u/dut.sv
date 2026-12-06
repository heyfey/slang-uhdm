program prg (input logic [3:0] i, output logic [3:0] o);
  if (1) begin : g
    assign o = i;
  end
  else begin : h
    assign o = ~i;
  end
endprogram
