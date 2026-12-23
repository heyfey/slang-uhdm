module top #(parameter bit [3:0] P = 4'b0110)(output logic [3:0] o, output logic [1:0] s [4]);
  for (genvar i = 0; i < 4; i++) begin : g
    enum logic [1:0] {IDLE, RUN} st;
    assign o[i] = P[i];
    assign st = P[i] ? RUN : IDLE;
    assign s[i] = st;
  end
endmodule
