package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
endpackage
module ch #(parameter p::info_t [1:0] CP = '{'{a: 1'b0, off: 3'd0}, '{a: 1'b1, off: 3'd7}}) (input logic s, output logic [3:0] o);
  assign o = CP[s];
endmodule
module dut import p::*; (input logic s, output logic [3:0] o);
  localparam p::info_t [1:0] Info = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}};
  ch #(.CP(Info)) c1 (.s(s), .o(o));
endmodule
