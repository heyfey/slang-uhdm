package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    begin
      r.a = 3'd1;
      r.b = 3'd2;
      return r;
    end
  endfunction
  t_t w;
  assign w = f(x, y);
  assign o = w;
endmodule
