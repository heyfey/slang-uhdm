`define CC2(OP) {2'b0, NO``OP}
module top(output logic [4:0] y);
  localparam logic [2:0] NOEEEEE = 3'd2;
  assign y = `CC2(EEEEE);
endmodule
