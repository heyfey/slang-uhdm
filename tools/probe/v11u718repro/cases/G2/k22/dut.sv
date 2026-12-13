package pa;
  typedef logic [3:0] v_t;
  typedef v_t w_t;
  function automatic w_t fa(int unsigned n);
    automatic w_t r;
    r = '0;
    r[1] = n[0];
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pa::w_t A = pa::fa(3);
  assign o = '0;
endmodule
