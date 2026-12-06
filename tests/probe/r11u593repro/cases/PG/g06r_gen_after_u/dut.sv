program prg (input logic [3:0] i, output logic [3:0] o);
  wire [3:0] w;
  assign w = i;
  if (1) begin : g
    assign o = w;
  end
endprogram
