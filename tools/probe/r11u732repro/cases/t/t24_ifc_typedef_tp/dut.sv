interface types_if;
   typedef logic [7:0] d_t;
   typedef struct packed { d_t data; logic tail; } s_t;
endinterface
module child #(parameter type T = logic) (input T i, output logic [8:0] o);
   assign o = i;
endmodule
module m (types_if types, input logic [8:0] x, output logic [8:0] o);
   typedef types.s_t s_t;
   child #(.T(s_t)) u (.i(x), .o(o));
endmodule
module dut (input logic [8:0] x, output logic [8:0] o, output logic [8:0] o2);
   types_if t ();
   m u1 (.types(t), .x(x), .o(o));
   m u2 (.types(t), .x(x), .o(o2));
endmodule
