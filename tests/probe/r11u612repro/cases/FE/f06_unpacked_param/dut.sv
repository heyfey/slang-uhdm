module top #(parameter int N = 3)(input logic e [N], output logic o);
  always_comb begin
    o = 1'b1;
    foreach (e[i]) o &= e[i];
  end
endmodule
