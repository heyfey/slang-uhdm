module c #(parameter int P = 1, parameter int Q = 3, parameter int W = 8);
  logic [16-1:0] o;
  assign o = 8'(P) - 8'd1;
endmodule
module top;
  c #(.P(200)) u();
endmodule
