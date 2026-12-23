module r #(parameter real GAIN = 3.25, parameter real OFS = -0.5) (output int o);
  localparam int K = int'(GAIN*4.0);
  localparam integer K2 = integer'(GAIN + OFS);
  localparam longint K3 = longint'(-GAIN);
  localparam int K4 = int'(GAIN/3.0);
  localparam logic [7:0] K5 = byte'(GAIN*2.0);
  localparam int K6 = int'(GAIN);
  localparam shortint K7 = shortint'(GAIN*1.0e2);
  parameter int P8 = int'(OFS*OFS);
  assign o = K + K2 + K3 + K4 + K5 + K6 + K7 + P8;
endmodule
module y02(output int a, b, c);
  r u0(a);
  r #(.GAIN(3.4)) u1(b);
  r #(.GAIN(0.1), .OFS(1.0e-3)) u2(c);
endmodule
