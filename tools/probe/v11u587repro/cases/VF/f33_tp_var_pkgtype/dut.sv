package p;
  typedef logic [5:0] w_t;
endpackage
module sub #(parameter type T = logic [3:0]) (input logic a, output logic y);
  T [1:0] v;
  assign v = '0;
  always_comb begin
    y = a;
    foreach (v[i]) y = y ^ v[i][0];
  end
endmodule
module dut (input logic a, output logic y1, output logic y2);
  sub #(.T(p::w_t)) u1 (.a(a), .y(y1));
  sub u2 (.a(a), .y(y2));
endmodule
