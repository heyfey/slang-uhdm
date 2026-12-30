module top (output logic [7:0] o);
  parameter [96:0] P = 97'd6;
  assign o = 1'b1 ? P : 8'd0;
endmodule
