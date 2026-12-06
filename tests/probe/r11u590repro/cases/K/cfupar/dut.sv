package p;
  class T #(int N = 1); int a; endclass
endpackage
import p::*;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
