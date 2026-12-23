module dut (input logic [7:0] d, output logic [5:0] o);
  typedef struct packed { logic [2:0] hi; logic [2:0] lo; } pair_t;
  function automatic pair_t f(input logic [7:0] v);
    pair_t s;
    s = '0;
    s.lo = v[2:0];
    if (s == '0) s.hi = 3'b1;
    return s;
  endfunction
  assign o = f(d);
endmodule
