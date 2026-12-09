function automatic int f(int a); return a; endfunction
typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [f(N)-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
