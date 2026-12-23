// pass 571 FE: foreach over an input port packed array of a type parameter.
module dut #(parameter type el_t = logic [3:0]) (input el_t [3:0] d, output logic [15:0] o);
  always_comb begin
    o = '0;
    foreach (d[i]) o[i*4+:4] = d[i];
  end
endmodule
