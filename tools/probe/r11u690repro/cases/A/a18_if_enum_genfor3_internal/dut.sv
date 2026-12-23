interface typ (input logic [5:0] d, output logic o);
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = x.k == B;
endinterface
module top (input logic [5:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    typ t(.d(d), .o(o[i]));
  end
endmodule
