module dut (input logic a, output logic [62:0] b);
  localparam int K = 9;
  localparam type it_t = struct packed { logic [62:0] x; logic [62:0] y; };
  localparam it_t I = '{x: 63'(64'hFFFF_FFFF_FFFF_FFFF), y: 63'(3)};
  assign b = a ? I.x : I.y;
endmodule
