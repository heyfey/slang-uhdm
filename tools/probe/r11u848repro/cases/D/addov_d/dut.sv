// task 848 grid D: a struct member bound adding an escaped parameter to an overridden one (EmitHelpers addOvRisk109's lookup)
module sub #(parameter int W = 2)(input logic i, output logic o);
  localparam int \9num = 1;
  typedef struct packed { logic [\9num + W:0] f; logic g; } s_t;
  s_t v;
  assign v = '0;
  assign o = i ^ v.g;
endmodule
module top(input logic i, output logic o);
  sub #(.W(3)) u (.i(i), .o(o));
endmodule
