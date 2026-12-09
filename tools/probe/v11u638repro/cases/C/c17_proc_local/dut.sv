localparam int W = 4;
typedef logic [W-1:0] T;
module top(input logic [7:0] y, output logic o);
  always_comb begin
    T [1:0] v;
    v = y;
    o = v[0][0];
  end
endmodule
