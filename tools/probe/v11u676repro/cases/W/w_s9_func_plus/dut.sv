module top (output logic [3:0] o);
  typedef struct packed { logic a; logic b; logic c; logic d; logic e; logic f; } e_t;
  function automatic e_t mk(input logic [5:0] v); return e_t'(v); endfunction
  typedef logic [5:0] v_t;
  localparam e_t EA = mk(6'b010011) + 6'd0;
  assign o = EA[3:0];
endmodule
