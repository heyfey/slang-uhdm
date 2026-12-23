interface bif #(parameter type T = logic) ();
  T u;
  function automatic T get();
    return u;
  endfunction
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u.a;
endmodule
