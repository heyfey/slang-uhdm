localparam int W = 4;
typedef logic [W-1:0] T;
module top(input logic [15:0] y, output logic o);
  if (1) begin : g
    T [1:0][1:0] x;
    assign x = y;
    assign o = x[0][0][0];
  end
endmodule
