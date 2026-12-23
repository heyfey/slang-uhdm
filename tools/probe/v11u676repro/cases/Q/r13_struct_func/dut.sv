module top (output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; logic [1:0] c; } e_t;
  function automatic e_t mk(input logic [5:0] v); return e_t'(v); endfunction
  localparam e_t EA = mk(6'b010011);
  assign o = EA[3:0];
endmodule
