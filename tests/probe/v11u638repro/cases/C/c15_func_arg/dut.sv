localparam int W = 4;
typedef logic [W-1:0] T;
module top(input logic [7:0] y, output logic o);
  function automatic logic f(input T [1:0] a);
    return a[0][0];
  endfunction
  assign o = f(y);
endmodule
