module top #(parameter bit [7:0] P = 8'hA5)(input logic [7:0] a, output logic [7:0] o, output logic [7:0] p, output logic [1:0] q [8]);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = ~P[i];
    assign p[i] = a[i] ? P[i] : 1'b0;
    assign q[i] = {P[i], a[i]};
  end
endmodule
