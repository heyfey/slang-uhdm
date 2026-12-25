`define EV enum logic [1:0] {A, B} e;
module top(output logic [1:0] y);
  `EV
  assign y = e;
endmodule
