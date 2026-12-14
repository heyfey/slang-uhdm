package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
endpackage
module ch (input p::info_t i, output logic [3:0] o);
  assign o = i;
endmodule
module m #(parameter p::info_t Info = '{a: 1'b1, off: 3'd3}) (output logic [3:0] o);
  ch c1 (.i(Info), .o(o));
endmodule
module dut (output logic [3:0] o, output logic [3:0] o2);
  m u1 (.o(o));
  m #(.Info('{a: 1'b0, off: 3'd5})) u2 (.o(o2));
endmodule
