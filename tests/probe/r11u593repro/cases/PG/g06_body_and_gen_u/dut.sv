program prg (input logic [3:0] i, output logic [3:0] o);
  wire [3:0] w;
  if (1) begin : g
    assign o = w;
  end
  assign w = i;
endprogram
