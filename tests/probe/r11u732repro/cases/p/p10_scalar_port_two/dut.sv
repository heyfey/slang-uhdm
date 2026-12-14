package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
endpackage
module ch (input p::info_t i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (output logic [3:0] o, output logic [3:0] o2);
  localparam p::info_t Info = '{a: 1'b1, off: 3'd3};
  ch c1 (.i(Info), .o(o));
  ch c2 (.i(Info), .o(o2));
endmodule
