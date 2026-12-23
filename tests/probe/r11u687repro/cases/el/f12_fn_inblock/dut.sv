module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  function automatic logic [3:0] f(logic [1:0] x);
    begin
      e_t [1:0] v;
      v = x;
      return v;
    end
  endfunction
  assign o = f(i);
endmodule
