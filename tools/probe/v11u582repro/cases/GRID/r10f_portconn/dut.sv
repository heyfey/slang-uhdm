module top (output logic [31:0] q);
  localparam real P = 3.5;
  sub u(.i(P), .o(q));
endmodule
module sub (input logic [7:0] i, output logic [31:0] o);
  assign o = i;
endmodule
