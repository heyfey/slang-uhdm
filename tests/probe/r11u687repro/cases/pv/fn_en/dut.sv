module top(input logic [1:0] i, output logic [3:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic logic [3:0] f(logic [1:0] x);
    e_t [1:0] v;
    v = x;
    return v;
  endfunction
  assign o = f(i);
endmodule
