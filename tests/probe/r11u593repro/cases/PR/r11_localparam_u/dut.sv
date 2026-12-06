program prg (input logic [3:0] i, output logic [3:0] o);
  localparam logic [3:0] L = 4'd3;
  assign o = i ^ L;
endprogram
