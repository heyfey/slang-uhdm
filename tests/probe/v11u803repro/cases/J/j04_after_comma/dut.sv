`define CC(OP) {NO``OP, 1'b0}
module top(output logic [3:0] y);
  localparam logic [2:0] NOEEEEE = 3'd2;
  assign y = `CC(EEEEE);
endmodule
