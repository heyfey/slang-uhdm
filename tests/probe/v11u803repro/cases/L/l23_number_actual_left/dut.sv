`define W(N) N``'d1
module top(output logic [7:0] y);
  assign y = `W(8) + `W(4);
endmodule
