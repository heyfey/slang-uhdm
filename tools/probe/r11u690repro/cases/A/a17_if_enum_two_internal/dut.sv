interface typ (input logic [5:0] d, output logic o);
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = x.k == B;
endinterface
module top (input logic [5:0] d, output logic [1:0] o);
  typ t0(.d(d), .o(o[0]));
  typ t1(.d(~d), .o(o[1]));
endmodule
