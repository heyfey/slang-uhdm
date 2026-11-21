module top(output logic [7:0] o);
  parameter logic [7:0] P = 4'b?01;
  assign o = P;
endmodule
