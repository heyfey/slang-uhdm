module dut (input logic a, output logic [127:0] b);
  localparam int K = 9;
  localparam type it_t = struct packed { logic [127:0] x; logic [127:0] y; };
  localparam it_t I = '{x: 128'(1), y: 128'(3)};
  assign b = a ? I.x : I.y;
endmodule
