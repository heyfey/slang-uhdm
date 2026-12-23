interface typ ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  typedef f_t h_t;
  h_t x;
endinterface
module top (input logic [5:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    typ t();
    assign t.x = d;
    assign o[i] = t.x.k == 2'd1;
  end
endmodule
