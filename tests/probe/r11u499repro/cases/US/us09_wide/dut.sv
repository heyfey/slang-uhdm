module sub #(parameter W = 31, parameter P = 31'h10000001) (output logic [W-1:0] o);
  assign o = P;
endmodule
module top (output logic [57:0] o);
  sub #(.W(58), .P(58'h8000000001)) u(o);
endmodule
