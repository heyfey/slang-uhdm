package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  task automatic tk(input logic a, output t_t y);
    y = {4{a}};
  endtask
  always_comb tk(s, o);
endmodule
