module top(input logic [1:0] i, output logic [3:0] o [2]);
  typedef struct packed {logic a; logic b;} e_t;
  for (genvar g = 0; g < 2; g++) begin : gg
    function automatic logic [3:0] f(logic [1:0] x);
      e_t [1:0] v;
      v = x;
      return v;
    endfunction
    assign o[g] = f(i);
  end
endmodule
