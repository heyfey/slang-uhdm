module m #(parameter logic [1:0] P = 0) (output logic [1:0] a);
  assign a = P;
endmodule
module top (output logic [1:0] o);
  parameter logic [1:0] X = 2'b01;
  m #(.P(~X)) u (.a(o));
endmodule
