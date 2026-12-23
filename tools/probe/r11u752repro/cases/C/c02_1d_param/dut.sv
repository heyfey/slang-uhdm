module top #(parameter int Width = 2) (output logic [3:0] o);
  logic [Width-1:0] f;
  assign f = '0;
  assign o = f;
endmodule
