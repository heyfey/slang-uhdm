module dut (input logic a, output logic [64:0] b);
  localparam int K = 9;
  localparam type it_t = struct packed { logic [64:0] x; logic [64:0] y; };
  localparam it_t I = '{x: 65'(-1), y: 65'(3)};
  assign b = a ? I.x : I.y;
endmodule
