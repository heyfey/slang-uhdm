`define PD parameter int X = 1, parameter int I = 2
module sub #(parameter int J0 = 0, `PD, parameter int J = 3) (output logic [7:0] o);
  assign o = 8'(J0 + X + I + J);
endmodule
module top(output logic [7:0] o);
  sub u(.o(o));
endmodule
