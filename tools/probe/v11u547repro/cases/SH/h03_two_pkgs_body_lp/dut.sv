// ownParamPhantomElabPa547: v11u547 attack SH/h03_two_pkgs_body_lp
package p;
  parameter int N = 3;
endpackage
package q;
  parameter int N = 7;
endpackage
module dut(output logic [7:0] y);
  import p::*;
  import q::*;
  localparam int N = 21;
  assign y = N;
endmodule
