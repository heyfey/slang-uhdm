module top (input logic clk, output logic [7:0] o);
  localparam type T = struct packed { logic [3:0] op; logic [7:0] a; };
  var T [3:0] x;
  always_ff @(posedge clk) x <= '0;
  assign o = x[0].a;
endmodule
