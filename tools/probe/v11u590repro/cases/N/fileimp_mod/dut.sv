package p;
  typedef struct packed {logic [3:0] a;} T;
endpackage
import p::*;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] T;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
