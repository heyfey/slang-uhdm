program prg (input logic [3:0] i, output logic [3:0] o);
  wire [3:0] w;
  if (1) begin : g
    assign o = w;
  end
  assign w = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
