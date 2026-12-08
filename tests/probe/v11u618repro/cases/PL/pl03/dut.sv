module top(output logic [7:0] o);
  parameter bit [7:0] P = 8'hF0 / 8'h0 + 1;
  assign o = P;
endmodule
