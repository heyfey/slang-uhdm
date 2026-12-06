program p #(parameter N = 2) (input logic [7:0] a, output logic [7:0] y);
  localparam logic [-1:-N] P = '1;
  initial begin : blk
    logic [7:0] m [N-1:0];
    m[0] = a;
    y = m[0] + P;
  end
endprogram
module top(input logic [7:0] a, output logic [7:0] y);
  p u(.a(a), .y(y));
endmodule
