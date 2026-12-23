// v11u500 attack: default is a package typedef; overridden by another package typedef.
package pq;
  typedef logic [11:0] word_t;
  typedef logic [2:0] tiny_t;
endpackage
module leaf #(parameter type w_t = pq::word_t) (output logic o);
  localparam int N = $bits(w_t);
  localparam int L = $clog2($bits(w_t));
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.w_t(pq::tiny_t)) u2 (.o(o2));
endmodule
