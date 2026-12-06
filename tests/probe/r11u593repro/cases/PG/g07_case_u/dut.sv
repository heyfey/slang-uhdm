program prg (input logic [3:0] i, output logic [3:0] o);
  case (1)
    1: begin : g
      assign o = i;
    end
  endcase
endprogram
