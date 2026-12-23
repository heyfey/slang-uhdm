// pass 784 verifier grid QV: n01 with the unpacked dimension in a typedef (`typedef logic [3:0] arr_t [5]; input arr_t d`)
typedef logic [3:0] arr_t [5];
module dut (input arr_t d, output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
