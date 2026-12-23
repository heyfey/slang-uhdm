package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  typedef union packed { logic [7:0] b; logic [7:0] c; } un_t;
endpackage
module ch #(parameter int N = 2) (input pk::pkt_t [N-1:0] pv, output logic [N-1:0][11:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    assign o[k] = pv[k].hdr;
  end
endmodule
module top (input pk::pkt_t [2:0] x, output logic [2:0][11:0] y);
  ch #(.N(3)) u (.pv(x), .o(y));
endmodule
