package np;
  typedef struct packed { int signed off; logic [3:0] g; } n_t;
  localparam n_t NV = '{off: -5, g: 4'd2};
endpackage
module top(output int y);
  assign y = np::NV.off;
endmodule
