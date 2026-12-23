package p;
  typedef union packed {logic [3:0] a; logic [3:0] b;} T;
endpackage
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  import p::*;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
