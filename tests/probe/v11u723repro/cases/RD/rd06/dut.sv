package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  parameter info_t [1:0] Info = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}};
endpackage
module ch #(parameter p::info_t S = '{a: 1'b0, off: 3'd0}) (input logic [5:0] i, output logic [5:0] o);
  assign o = i;
endmodule
module dut import p::*; (input logic [11:0] d, output logic [11:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    ch #(.S(Info[k])) c (.i(d[Info[k].off*2 +: 6]), .o(o[Info[k].off*2 +: 6]));
  end
endmodule
