package pq;
  parameter int unsigned MSB = 33;
  parameter int MSBS = 7;
  localparam int unsigned LSB = 2;
  parameter logic [3:0] NV = 4'd9;
endpackage
module ch import pq::*; #(
  parameter logic [MSB:0] RstAddr [4] = '{default: '0},
  parameter logic [MSB:0] One = '0,
  parameter logic [MSB:LSB] Two = '0,
  parameter logic [MSBS:0] Sgn = '0,
  parameter logic [pq::MSB:0] Qual [2] = '{default: '0},
  parameter logic [MSB-1:0] Minus [2] = '{default: '0},
  parameter logic [NV:0] Vec = '0,
  parameter bit [MSB:0] Bits [2][2] = '{default: '0}
) (input logic [MSB:0] i, output logic [MSB:0] o, output logic [MSB:0] p [2]);
  logic [MSB:0] v;
  logic [MSB:0] arr [3];
  localparam logic [MSB:0] Loc [2] = '{default: '1};
  assign v = i ^ One ^ RstAddr[1] ^ Loc[0] ^ Qual[1] ^ 34'(Two) ^ 34'(Sgn) ^ 34'(Minus[0]) ^ 34'(Vec) ^ Bits[1][0];
  assign arr[0] = v;
  assign arr[1] = v;
  assign arr[2] = v;
  assign o = arr[2];
  assign p[0] = v;
  assign p[1] = v;
endmodule
module dut import pq::*; (input logic [MSB:0] i, output logic [MSB:0] a, b, output logic [MSB:0] x [2], output logic [MSB:0] y [2]);
  ch u0 (.i(i), .o(a), .p(x));
  ch #(.RstAddr('{default: 34'h5})) u1 (.i(i), .o(b), .p(y));
endmodule
