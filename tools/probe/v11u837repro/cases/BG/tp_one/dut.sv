typedef bit t0;
module top #(parameter type T = t0) (input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(T);
  assign w = x;
endmodule
