package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef struct packed { logic [1:0][4:0] lane; logic ok; } ln_t;
endpackage
module sink #(parameter int WID = 1) (input logic [WID-1:0] d_i, output logic [31:0] q_o);
  assign q_o = 32'(d_i);
endmodule
module ma (input pk::pkt_t [2:0] pv, output logic [31:0] o);
  sink #(.WID($bits(pv[1].hdr))) u (.d_i('0), .q_o(o));
endmodule
module mb (input pk::ln_t [1:0] lq, output logic [31:0] o);
  sink #(.WID($bits(lq[0].lane))) u (.d_i('0), .q_o(o));
endmodule
module top (input pk::pkt_t [2:0] pv, input pk::pkt_t ps, input pk::ln_t [1:0] lq, output logic [7:0][31:0] o);
  ma a (.pv(pv), .o(o[0]));
  mb b (.lq(lq), .o(o[1]));
endmodule
