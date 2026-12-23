module top (input logic [5:0] d, output logic o);
  typedef logic [1:0] pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = x.k == 2'd1;
endmodule
