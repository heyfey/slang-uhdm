package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
  function automatic cfg_t mk(int n);
    cfg_t c;
    c.F = 16'(n * 3);
    c.T = 8'd1;
    return c;
  endfunction
endpackage
module dut import pk::*; #(parameter cfg_t P = mk(1000)) (output logic [3:0] o);
  assign o = P.F[7:4];
endmodule
