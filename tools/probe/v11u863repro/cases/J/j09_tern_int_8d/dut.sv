module top (output logic [7:0] o);
  parameter int P = 8'd3;
  assign o = 1'b1 ? P : 8'd0;
endmodule
