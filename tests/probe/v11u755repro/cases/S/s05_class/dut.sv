package cp;
  class c #(parameter int A = 1);
    localparam bit X = A && 1'b1;
    int v;
  endclass
endpackage
module top (output logic o);
  assign o = 1'b1;
endmodule
