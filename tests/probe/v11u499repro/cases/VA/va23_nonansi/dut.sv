module sub (o);
  parameter P = 1;
  output logic [15:0] o;
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(10'h3f)) u(o);
endmodule
