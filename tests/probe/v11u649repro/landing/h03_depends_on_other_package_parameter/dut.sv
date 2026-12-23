package q;
  parameter logic [7:0] A = 8'h3;
endpackage
package p;
  parameter logic [7:0] W = q::A + 8'd1;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
