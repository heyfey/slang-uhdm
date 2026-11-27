// r11u550 I/i09: control, an indexed part-select that IS an element of a concatenation target.
module dut(input logic [3:0] d, input logic [2:0] s, output logic [7:0] v, output logic [1:0] w);
  always_comb begin
    v = '0;
    {v[s +: 2], w} = d;
  end
endmodule
