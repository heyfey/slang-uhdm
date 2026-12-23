package p;
  typedef logic [7:0] data_t;
endpackage
module m #(parameter type T = logic [3:0]) (input T [1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut(input p::data_t [1:0] a, output logic y);
  m #(.T(p::data_t)) u1 (.d(a), .y(y));
endmodule
