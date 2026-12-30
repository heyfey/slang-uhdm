module leaf #(parameter [7:0] W = 8 'd 3) (output logic [7:0] y);
  assign y = W;
endmodule
module top(output logic [7:0] y, output logic [15:0] k);
  parameter [15:0] K = 16 'h 00_ff;
  leaf #(.W(8 'h 2A)) u(.y(y));
  assign k = K;
endmodule
