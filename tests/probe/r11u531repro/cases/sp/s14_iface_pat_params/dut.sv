interface ifc #(parameter logic [7:0] A = 8'h05) ();
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: 8'h06};
  logic [15:0] v;
  assign v = S;
endinterface
module top (output logic [15:0] o);
  ifc #(.A(8'h11)) u ();
  assign o = u.v;
endmodule
