// v11u500 attack: packed union default, $bits of a member of a signal over it.
package pun;
  typedef union packed { logic [5:0] w; logic [5:0] v; } u_t;
endpackage
module leaf #(parameter type d_t = pun::u_t) (input d_t r, output logic o);
  localparam int W = $bits(r.w);
  assign o = r.w[0];
endmodule
module dut(input pun::u_t i, output logic o1);
  leaf u1 (.r(i), .o(o1));
endmodule
