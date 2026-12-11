module pm (input logic [3:0] t);
  logic [3:0] d;
  assign d = t;
endmodule
module top (input logic [3:0] t, output logic [3:0] y);
  pm ps[2] (.*);
  assign y = t;
endmodule
