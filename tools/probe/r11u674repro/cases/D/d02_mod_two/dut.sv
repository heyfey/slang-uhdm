module top (input logic [7:0] a, output logic [7:0] y [2]);
  logic [7:0] s, f;
  assign s = a;
  assign f = s;
  assign y[0] = f;
  assign y[1] = f;
endmodule
