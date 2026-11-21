// v11u500 attack: kept $bits of a signal over a type parameter passed to a function with a parameter actual.
package pf;
  function automatic int addw(int a, int b);
    return a + b;
  endfunction
endpackage
module leaf #(parameter type d_t = logic [4:0], parameter int W = 3) (input d_t r, output logic o);
  localparam int P = pf::addw($bits(r), W);
  localparam int Q = pf::addw($bits(d_t), 1);
  assign o = r[0];
endmodule
module dut(input logic [4:0] i, input logic [8:0] j, output logic o1, o2);
  leaf u1 (.r(i), .o(o1));
  leaf #(.d_t(logic [8:0]), .W(5)) u2 (.r(j), .o(o2));
endmodule
