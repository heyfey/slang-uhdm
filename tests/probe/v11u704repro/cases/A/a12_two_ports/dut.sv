package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  typedef union packed { logic [7:0] b; logic [7:0] c; } un_t;
endpackage
module top (input pk::pkt_t [2:0] pv, input pk::pkt_t [1:0] pw, output logic [2:0][11:0] o, output logic [1:0][2:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k] = pv[k].hdr;
  end
  assign q[0] = pw[0].pay;
  assign q[1] = pw[1].pay;
endmodule
