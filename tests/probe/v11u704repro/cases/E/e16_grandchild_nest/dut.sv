package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef struct packed { logic [1:0][4:0] lane; logic ok; } ln_t;
  typedef struct packed { ln_t [1:0] in; logic z; } ow_t;
endpackage
module sink #(parameter int WID = 1) (input logic [WID-1:0] d_i, output logic [31:0] q_o);
  assign q_o = 32'(d_i);
endmodule
module mid #(parameter int WID = 1) (input logic [WID-1:0] d_i, input pk::ln_t [1:0] lq, output logic [31:0] q_o, output logic [31:0] r_o);
  sink #(.WID($bits(lq[1].lane))) g (.d_i('0), .q_o(r_o));
  assign q_o = 32'(d_i);
endmodule
module top (input pk::pkt_t [2:0] pv, input pk::ln_t [1:0] lq, output logic [7:0][31:0] o);
  mid #(.WID($bits(pv[0].hdr))) u0 (.d_i('0), .lq(lq), .q_o(o[0]), .r_o(o[1]));
  mid #(.WID(3)) u1 (.d_i('0), .lq(lq), .q_o(o[2]), .r_o(o[3]));
endmodule
