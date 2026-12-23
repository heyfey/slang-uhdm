module top(input logic [3:0] d, output logic [7:0] o);
  logic [1:0][3:0] r [2];
  assign r[0][0] = d;
  assign r[0][1] = ~d;
  assign r[1] = r[0];
  assign o = r[1];
endmodule
