package p;
  typedef struct packed {
    logic ill;
    logic w;
  } c_t;
  localparam c_t C = '{ill: 1'bx, w: 1'b1};
endpackage

module sub #(parameter logic ILL = 1'bx) (output logic o);
  assign o = ILL;
endmodule

module top (output logic o);
  import p::*;
  sub #(.ILL(C.ill)) u (.o(o));
endmodule
