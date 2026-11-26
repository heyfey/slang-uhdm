module sub (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  sub u (.i((P != 0) ? x + 8'd1 : 8'h0F), .o(o));
endmodule
