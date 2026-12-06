module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y, z);
  logic [7:0] g [N-1:0];
  always_comb begin : blk
    logic [7:0] m [N-1:0];
    m[0] = a;
    y = m[0];
  end
  logic [7:0] h [N-1:0];
  assign g[0] = a;
  assign h[0] = g[0];
  assign z = h[0];
endmodule
