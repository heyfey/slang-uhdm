// r11u550 I/i04: one-index LHS, blocking, index is `sel[2 -: 2]`.
module dut(input logic [7:0] sel, output logic [3:0] v);
  always_comb begin
    v = '0;
    v[sel[2 -: 2]] = 1'b1;
  end
endmodule
