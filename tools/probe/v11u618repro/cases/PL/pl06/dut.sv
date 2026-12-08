module top(output logic [3:0] o);
  parameter logic [3:0] P = 4'd2 ** -1;
  assign o = P;
endmodule
