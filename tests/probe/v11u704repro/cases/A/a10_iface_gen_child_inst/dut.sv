package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  typedef union packed { logic [7:0] b; logic [7:0] c; } un_t;
endpackage
module leaf (input logic [11:0] a, output logic [11:0] b);
  assign b = a;
endmodule
module top (input pk::pkt_t [2:0] pv, output logic [2:0][11:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    leaf l (.a(pv[k].hdr), .b(o[k]));
  end
endmodule
