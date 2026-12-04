// pass 571 FE: foreach over a module variable packed array of a type parameter.
module dut #(parameter type el_t = logic [3:0]) (input logic [15:0] a, output logic [15:0] o);
  el_t [3:0] d;
  assign d = a;
  always_comb begin
    o = '0;
    foreach (d[i]) o[i*4+:4] = d[i];
  end
endmodule
