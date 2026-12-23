module sub #(parameter int P = 1) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? x + 8'd1 : 8'h44;
endmodule
module top (input logic [7:0] x, output logic [7:0] o);
  sub #(.P(0)) a (.x(x), .o(o));
endmodule
