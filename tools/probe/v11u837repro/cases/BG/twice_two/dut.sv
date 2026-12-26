typedef bit t0;
typedef t0 t1;
module ch(output logic signed [31:0] n);
  assign n = $bits(t1);
endmodule
module top(input logic x, output logic signed [31:0] n, output logic signed [31:0] n2, output logic w);
  ch a(.n(n));
  ch b(.n(n2));
  assign w = x;
endmodule
