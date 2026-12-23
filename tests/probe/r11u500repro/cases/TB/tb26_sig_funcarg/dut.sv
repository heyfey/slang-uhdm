// r11u500 TB: `$bits(r.a)` of a port over a type parameter as a FUNCTION actual (TypeParamPortBits shape).
package pk;
  typedef struct packed { logic [4:0] a; logic b; } s_t;
  function automatic int unsigned plus(int unsigned x, int unsigned y);
    return x + y;
  endfunction
endpackage
module child #(parameter type req_t = logic) (input req_t r, output logic o);
  localparam int unsigned P = pk::plus($bits(r.a), 32);
  assign o = ^r;
endmodule
module dut(input pk::s_t r, output logic o);
  child #(.req_t(pk::s_t)) u (.r(r), .o(o));
endmodule
