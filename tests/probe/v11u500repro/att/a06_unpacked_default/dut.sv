// v11u500 attack: default is an unpacked-array typedef.
package pu;
  typedef logic [3:0] quad_t [2];
  typedef logic [1:0] pair_t [3];
endpackage
module leaf #(parameter type arr_t = pu::quad_t) (output logic o);
  localparam int AW = $bits(arr_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.arr_t(pu::pair_t)) u2 (.o(o2));
endmodule
