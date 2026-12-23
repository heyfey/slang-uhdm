localparam int W = 4;
module top(input logic [7:0] y, output logic o);
  if (1) begin : g
    typedef logic [W-1:0] T;
    T [1:0] v;
    assign v = y;
    assign o = v[0][0];
  end
endmodule
