// task 848 grid D: a struct member bound reading a member of an escaped struct parameter (EmitHelpers memberReadEnc109's lookup)
module top(input logic i, output logic o);
  typedef struct packed { logic [3:0] m; } p_t;
  localparam p_t \9p = '{m: 4'd3};
  typedef struct packed { logic [\9p .m + 1:0] f; logic g; } s_t;
  s_t v;
  assign v = '0;
  assign o = i ^ v.g;
endmodule
