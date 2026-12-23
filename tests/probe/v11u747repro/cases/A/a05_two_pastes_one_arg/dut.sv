`define D(Q) Q``_a + Q``_b
module top(output logic [3:0] y);
  logic [3:0] r_a, r_b;
  assign r_a = 4'd1;
  assign r_b = 4'd2;
  assign y = `D(r) + 4'd0;
endmodule
