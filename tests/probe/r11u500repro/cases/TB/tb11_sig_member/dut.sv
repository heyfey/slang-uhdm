// r11u500 TB: `$bits(r.a)` of a struct port typed by a type parameter.
package pk;
  typedef struct packed { logic [6:0] a; logic [2:0] b; } s_t;
endpackage
module child #(parameter type req_t = logic) (input req_t r, output logic o);
  localparam int D = $bits(r.a);
  assign o = r;
endmodule
module dut(input pk::s_t r, output logic o);
  child #(.req_t(pk::s_t)) u (.r(r), .o(o));
endmodule
