module top (output logic [3:0] o);
  parameter [7:0] R = 4'b11;
  logic [R:0] q;
  assign o = 4'd0;
endmodule
