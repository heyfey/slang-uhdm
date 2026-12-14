package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
endpackage
module ch (input p::info_t i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (output logic [3:0] o);
  localparam p::info_t Info = '{a: 1'b1, off: 3'd3};
  if (1) begin : g
    ch c1 (.i(Info), .o(o));
  end
endmodule
