module top (input logic [5:0] d, output logic o);
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef union packed { pt_e k; logic [1:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d[1:0];
  assign o = x.k == B;
endmodule
