typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  function automatic logic f(input T [N-1:0] a);
    return a[0][0];
  endfunction
  assign o = f(x);
endmodule
