parameter int UA = 2;
parameter int UP = UA + 3;
module top(input logic [7:0] a, output logic [7:0] o);
  assign o = UP;
endmodule
