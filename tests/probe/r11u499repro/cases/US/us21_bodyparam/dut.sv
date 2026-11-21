module sub (output logic [15:0] o);
  parameter P = 1;
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(8'h12)) u(o);
endmodule
