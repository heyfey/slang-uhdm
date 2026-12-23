module cnt #(parameter int Width = 2) (output logic [3:0] o);
  localparam int NumCnt = 2;
  logic [NumCnt-1:0][Width-1:0] f;
  assign f = '0;
  assign o = f;
endmodule
module top (output logic [3:0] o);
  cnt #(.Width(2)) u(.o(o));
endmodule
