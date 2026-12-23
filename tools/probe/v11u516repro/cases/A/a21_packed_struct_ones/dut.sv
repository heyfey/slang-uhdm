module dut(input logic [7:0] a, output logic [7:0] y);
  typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
  function automatic logic [7:0] f(input logic [7:0] m);
    s_t r = '1;
    r.l = m[3:0];
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
