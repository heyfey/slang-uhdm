typedef logic [3:0] T;
module top #(parameter int N = 2)(input logic [7:0] y, output logic o);
  function automatic logic f;
    input T [N-1:0] a;
    f = a[0][0];
  endfunction
  assign o = f(y);
endmodule
