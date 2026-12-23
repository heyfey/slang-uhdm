module top (input logic [5:0] d, output logic o);
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] f; } f_t;
  function automatic logic is_b(pt_e v);
    return v == B;
  endfunction
  typedef f_t h_t;
  h_t x;
  assign x = d;
  assign o = is_b(x.k);
endmodule
