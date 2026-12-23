`define TJ2(OP, OQ) (NO``OP + NO``OQ)
module top(output int y);
  localparam int NOEEEEE = 2;
  localparam int NOFFFFFF = 3;
  assign y = `TJ2(EEEEE, FFFFFF);
endmodule
