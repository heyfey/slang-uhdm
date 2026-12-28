// task 848 grid D: a struct member bound adding a simple parameter to an overridden one (EmitHelpers addOvRisk109's lookup)
module sub #(parameter int W = 2)(input logic i, output logic o);
  localparam int num9= 1;
  typedef struct packed { logic [num9+ W:0] f; logic g; } s_t;
  s_t v;
  assign v = '0;
  assign o = i ^ v.g;
endmodule
module top(input logic i, output logic o);
  sub #(.W(3)) u (.i(i), .o(o));
endmodule
