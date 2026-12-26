typedef bit t0;
typedef t0 t1;
module ch #(parameter type T = logic) (output logic signed [31:0] n);
  assign n = $bits(T);
endmodule
module top(input logic x, output logic signed [31:0] n, output logic w);
  ch #(.T(t1)) c(.n(n));
  assign w = x;
endmodule
