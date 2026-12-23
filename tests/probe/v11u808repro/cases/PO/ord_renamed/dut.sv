package zeta;
  parameter int Z = alpha::A + 1;
endpackage
package mid;
  parameter int M = 5;
endpackage
package alpha;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = zeta::Z + mid::M;
endmodule
