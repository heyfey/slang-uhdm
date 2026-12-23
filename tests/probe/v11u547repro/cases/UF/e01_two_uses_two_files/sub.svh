module sub(input logic a, output logic [2:0] y);
  logic q [FW+1];
  assign q[0] = a;
  assign q[1] = a;
  assign q[2] = ~a;
  assign y = {q[2], q[1], q[0]};
endmodule
