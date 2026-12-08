module top(output logic [7:0] o);
  parameter logic [7:0] P = 8'd2/0;
  parameter logic [7:0] Q = P * 2;
  assign o = Q;
endmodule
