typedef enum logic [1:0] {A, B} e_t;
module dut #(parameter type T = logic [3:0]) (input logic a, output logic y);
  e_t [3:0] v;
  assign v = {4{A}};
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i][0];
  end
endmodule
