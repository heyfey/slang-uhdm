package pk;
  typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } pkt_t;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_t;
  typedef union packed { logic [7:0] b; logic [7:0] c; } un_t;
endpackage
module top (input logic [11:0] d, output pk::pkt_t [2:0] pv);
  for (genvar k = 0; k < 3; k++) begin : g
    assign pv[k] = '{hdr: d, pay: 3'd0};
  end
endmodule
