// r11u550 I/i10: control, an indexed part-select that IS the target (`v[s +: 2] = ..`), and one whose index reads a select.
module dut(input logic [1:0] d, input logic [2:0] s, input logic [7:0] k, output logic [7:0] v);
  always_comb begin
    v = '0;
    v[s +: 2] = d;
    v[k[2:0] +: 2] = d;
  end
endmodule
