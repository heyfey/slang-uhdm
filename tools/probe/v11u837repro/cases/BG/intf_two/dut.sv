typedef bit t0;
typedef t0 t1;
interface ifc(output logic signed [31:0] n);
  assign n = $bits(t1);
endinterface
module top(input logic x, output logic signed [31:0] n, output logic w);
  ifc i(n);
  assign w = x;
endmodule
