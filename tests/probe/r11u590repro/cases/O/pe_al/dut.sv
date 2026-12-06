package p;
  typedef logic [3:0] T0; typedef T0 T;
endpackage
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  import p::T; import p::T0;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
