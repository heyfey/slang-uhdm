module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  typedef struct packed { logic [3:0] h; logic [3:0] l; } p_t;
  function automatic logic [7:0] f(input logic [7:0] v);
    p_t r;
    r = '0;
    r.l = v[3:0];
    return r;
  endfunction
  assign y = f(s);
endmodule
