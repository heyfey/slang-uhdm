module sub #(parameter P = 2'b01) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(8'hA5)) u(o);
endmodule
