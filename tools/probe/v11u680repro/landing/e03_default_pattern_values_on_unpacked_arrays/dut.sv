module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  logic [7:0] m0 [0:3];
  logic [7:0] m1 [0:3];
  logic [7:0] m2 [0:3];
  logic [7:0] m3 [0:3];
  logic [39:0] m4 [0:1];
  logic [3:0] m5 [0:1];
  int m6 [0:1];
  logic [7:0] m7 [0:1][0:1];
  logic signed [7:0] m8 [0:1];
  logic [7:0] m9 [0:1];
  logic [7:0] m10 [0:1];
  logic [7:0] m11 [0:1];
  assign m0 = '{default: 8'hA5};
  assign m1 = '{default: '1};
  assign m2 = '{default: 0};
  assign m3 = '{0: 8'h01, default: 8'h02};
  assign m4 = '{default: 40'h1234567890};
  assign m5 = '{default: 4'h3};
  assign m6 = '{default: 7};
  assign m7 = '{default: '{default: 8'h11}};
  assign m8 = '{default: -1};
  assign m9 = '{default: 'x};
  assign m10 = '{default: P};
  assign m11 = '{default: a + 8'h1};
  assign o = m0[0] ^ m1[1] ^ m2[2] ^ m3[3] ^ m4[0][7:0] ^ {4'h0, m5[1]} ^ m6[0][7:0]
           ^ m7[1][0] ^ m8[1] ^ m9[0] ^ m10[1] ^ m11[0];
endmodule
