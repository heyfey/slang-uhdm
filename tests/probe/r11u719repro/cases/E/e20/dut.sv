package p;
  typedef logic [7:0] data_t;
endpackage
module child (input p::data_t [1:0] d);
endmodule
module top (input logic [15:0] x);
  child u0 (.d(x));
  child u1 (.d(x));
  for (genvar i = 0; i < 3; i++) begin : g
    child c (.d(x));
  end
endmodule
