module top(input logic x, output logic signed [31:0] n, output logic w);
  typedef bit t0;
  typedef t0 t;
  assign n = $bits(t);
  assign w = x;
endmodule
