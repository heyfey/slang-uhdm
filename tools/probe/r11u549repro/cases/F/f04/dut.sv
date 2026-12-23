// '1 to a struct member inside a function, runtime argument
module dut(input logic [3:0] a, output logic [7:0] y);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } p_t;
  function automatic p_t f(input logic [3:0] i);
    p_t r;
    r.lo = i;
    r.hi = '1;
    return r;
  endfunction
  assign y = f(a);
endmodule
