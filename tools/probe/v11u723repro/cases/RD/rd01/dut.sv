package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
endpackage
module ch (input p::info_t [1:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module dut import p::*; (output logic [7:0] o);
  localparam p::info_t [1:0] Info = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}};
  ch c1 (.i(Info), .o(o));
endmodule
