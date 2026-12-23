module top(output logic [15:0] a, output logic [15:0] b, output logic [15:0] c, output logic [15:0] d);
  parameter signed [1:0][7:0] PS = 16'h8001;
  parameter unsigned [1:0][7:0] PU = 16'h8002;
  parameter logic [1:0][7:0] PL = 16'h8003;
  parameter [1:0][7:0] PX [2] = '{16'h1, 16'h2};
  assign a = PS;
  assign b = PU;
  assign c = PL;
  assign d = PX[1];
endmodule
