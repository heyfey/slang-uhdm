module sub #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? x + 8'd1 : 8'h44;
endmodule
module top (input logic [7:0] x, output logic [7:0] o, output logic [7:0] p);
  sub #(.P(1)) a (.x(x), .o(o));
  sub #(.P(0)) b (.x(x), .o(p));
endmodule
