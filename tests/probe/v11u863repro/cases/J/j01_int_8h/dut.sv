module top (output logic [3:0] o);
  parameter int R = 8'h3;
  logic [R:0] q;
  assign o = 4'd0;
endmodule
