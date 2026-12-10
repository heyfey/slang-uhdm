module top(output logic [3:0] w);
  enum logic [1:0] {KA, KB} [1:0] ev;
  assign w = (KB == 2'd1) ? 4'd1 : 4'd0;
endmodule
