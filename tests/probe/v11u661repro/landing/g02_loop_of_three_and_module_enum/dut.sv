module top(input logic clk, input logic [3:0] d, output logic [2:0] o);
  typedef enum logic [1:0] {M0, M1, M2} m_t;
  m_t mv;
  assign mv = d[0] ? M1 : M0;
  for (genvar i = 0; i < 3; i++) begin : g
    enum logic [1:0] {A, B, C} st;
    assign st = d[i] ? B : A;
    assign o[i] = (st == B);
  end
endmodule
