// pass 571 FE: foreach over an input port whose type IS the type parameter (a vector).
module dut #(parameter type el_t = logic [3:0]) (input el_t d, output logic [3:0] o);
  always_comb begin
    o = '0;
    foreach (d[i]) o[i] = d[i];
  end
endmodule
