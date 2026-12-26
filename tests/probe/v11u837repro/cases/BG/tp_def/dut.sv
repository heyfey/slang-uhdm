typedef bit t0;
typedef t0 t1;
module top #(parameter type T = t1) (input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(T);
  assign w = x;
endmodule
