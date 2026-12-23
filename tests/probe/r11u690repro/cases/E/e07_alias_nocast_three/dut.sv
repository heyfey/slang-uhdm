interface typ #(parameter int W = 4) ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [W-1:0] d; } hdr_fields;
  typedef hdr_fields hdr_t;
endinterface
module des (typ types, input logic [5:0] d, output logic o);
  typedef types.hdr_t hdr_t;
  hdr_t h;
  assign h = d;
  assign o = h.k == 2'd1;
endmodule
module top (input logic [5:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    typ #(4) t();
    des u (.types(t), .d(d), .o(o[i]));
  end
endmodule
