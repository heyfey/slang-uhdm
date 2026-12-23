package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  typedef union packed { logic [7:0] b; logic [7:0] c; } un_t;
endpackage
module ch (input pk::pkt_t [2:0] pv, output logic [2:0][11:0] o);
  assign o[0] = pv[0].hdr;
endmodule
module top (input pk::pkt_t [2:0] x, output logic [2:0][11:0] y);
  ch u (.pv(x), .o(y));
endmodule
