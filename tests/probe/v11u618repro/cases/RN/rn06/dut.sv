module top(output logic [3:0] o);
  localparam int N = 4;
  parameter logic [N-1:0] P = 10/0;
  assign o = P;
endmodule
