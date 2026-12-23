typedef struct packed { logic a; logic [2:0] off; } info_t;
module ch (input info_t i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (output logic [3:0] o);
  localparam info_t Info = '{a: 1'b1, off: 3'd3};
  ch c1 (.i(Info), .o(o));
endmodule
