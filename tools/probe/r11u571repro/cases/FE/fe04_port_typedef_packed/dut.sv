// pass 571 FE: foreach over an input port packed array of a typedef.
typedef logic [3:0] el_t;
module dut(input el_t [3:0] d, output logic [15:0] o);
  always_comb begin
    o = '0;
    foreach (d[i]) o[i*4+:4] = d[i];
  end
endmodule
