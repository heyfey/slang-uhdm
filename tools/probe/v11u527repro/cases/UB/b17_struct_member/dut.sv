parameter int Z = 2;
module c;
  struct packed { logic [7:Z] f; } s;
endmodule
module top; c u(); endmodule
