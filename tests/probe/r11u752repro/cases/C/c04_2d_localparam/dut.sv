module top (output logic [3:0] o);
  localparam int NumCnt = 2;
  localparam int W = 2;
  logic [NumCnt-1:0][W-1:0] f;
  assign f = '0;
  assign o = f;
endmodule
