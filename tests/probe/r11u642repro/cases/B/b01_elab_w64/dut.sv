module dut (input logic a, output logic [63:0] b);
  localparam int K = 9;
  localparam type it_t = struct packed { logic [63:0] x; logic [63:0] y; };
  localparam it_t I = '{x: 64'(64'hFFFF_FFFF_FFFF_FFFF), y: 64'(3)};
  assign b = a ? I.x : I.y;
endmodule
