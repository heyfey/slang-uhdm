package pa;
  typedef logic [3:0] v_t;
  function automatic v_t fa(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module one (output logic [3:0] o);
  localparam pa::v_t A = pa::fa(2);
  localparam pa::v_t B = pa::fa(4);
  assign o = '0;
endmodule
module two (output logic [3:0] o);
  localparam pa::v_t A = pa::fa(2);
  assign o = '0;
endmodule
module top (output logic [3:0] a, b);
  one u1 (.o(a));
  two u2 (.o(b));
endmodule
