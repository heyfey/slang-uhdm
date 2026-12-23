module top #(parameter int W = 4) (input logic [5:0] d, output logic o);
  typedef struct packed { logic [1:0] k; logic [W-1:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = x.k == 2'd1;
endmodule
