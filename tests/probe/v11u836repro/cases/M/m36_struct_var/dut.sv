`define SV struct packed { logic [1:0] f; logic g; } s;
module top(output logic [2:0] y);
  `SV
  assign y = s;
endmodule
