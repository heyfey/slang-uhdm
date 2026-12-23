// pass 571 FE: foreach over an input port unpacked array of a type parameter.
module dut #(parameter type el_t = logic [3:0]) (input el_t d [4], output logic [15:0] o);
  always_comb begin
    o = '0;
    foreach (d[i]) o[i*4+:4] = d[i];
  end
endmodule
