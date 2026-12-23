module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  always_comb begin : blk
    logic [7:0] m [N-1:0];
    m[0] = a;
    y = m[0];
  end
endmodule
