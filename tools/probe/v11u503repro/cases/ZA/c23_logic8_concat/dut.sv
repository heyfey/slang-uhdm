module top(output logic [7:0] o);
  parameter logic [7:0] P = {2'bx1, 2'b0};
  assign o = P;
endmodule
