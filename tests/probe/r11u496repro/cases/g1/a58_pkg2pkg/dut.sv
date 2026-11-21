package p0;
  localparam logic [31:0] M = {1'b0, 31'd22};
endpackage
package p1;
  import p0::*;
  localparam logic [31:0] N = 32'h5;
endpackage
module dut (input logic [31:0] i, output logic o);
  import p1::*;
  import p0::*;
  assign o = (i == M) || (i == N);
endmodule
