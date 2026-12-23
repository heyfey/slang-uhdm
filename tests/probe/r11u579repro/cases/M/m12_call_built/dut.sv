package pk;
  typedef struct packed { logic [31:0] SIZE; logic [7:0] T; } cfg_t;
  function automatic cfg_t mk(int s);
    cfg_t c;
    c.SIZE = s;
    c.T = 8'd1;
    return c;
  endfunction
endpackage
module dut #(parameter pk::cfg_t P = pk::mk(22)) (output logic [3:0] o);
  assign o = P.SIZE[3:0];
endmodule
