`define MD(OP) NO``OP.value[1]
module top(output logic y);
  struct packed { logic [3:0] value; } NOEEEEE;
  assign NOEEEEE = 4'h5;
  assign y = `MD(EEEEE);
endmodule
