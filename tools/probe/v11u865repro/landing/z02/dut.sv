module top(output logic [3:0] y);
  parameter [3:0] A = 'd5;
  localparam [11:0] B = 'o17;
  parameter [0:0] C = 'b1;
  assign y = A;
endmodule
