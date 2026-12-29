module top #(parameter D = 4) (input logic [1:0] a, input logic c, output logic [3:0] z);
  logic [3:0] m [D];
  assign z = m[a];
  always_latch
    if (c) m[a] <= 4'd1;
endmodule
