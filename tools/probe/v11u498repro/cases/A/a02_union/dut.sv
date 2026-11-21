package up;
  typedef union packed { logic [7:0] raw; struct packed { logic [3:0] x; logic [3:0] z; } f; } u_t;
  localparam u_t UV = '{raw: 8'hC3};
endpackage
module top(output logic [7:0] y);
  assign y = up::UV.raw;
endmodule
