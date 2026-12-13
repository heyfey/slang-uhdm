package pa;
  typedef logic [3:0] v_t;
  typedef v_t w_t;
  function automatic v_t fa(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pa::w_t A = pa::fa(2);
  assign o = '0;
endmodule
