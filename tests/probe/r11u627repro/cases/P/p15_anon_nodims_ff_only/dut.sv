module top (input logic clk, output logic [7:0] o);
  localparam type T = struct packed { logic [3:0] op; logic [7:0] a; };
  T x;
  always_ff @(posedge clk) x <= '0;
  assign o = x.a;
endmodule
