module inner #(parameter type T = logic [3:0]) (input logic clk, input T d, output T q);
  typedef struct packed { T a; logic v; } m_t;
  m_t r;
  always_ff @(posedge clk) begin
    r.a <= d;
    r.v <= 1'b1;
  end
  assign q = r.a;
endmodule
module dut(input logic clk, input logic [6:0] d, output logic [6:0] q);
  inner #(logic [6:0]) u_in (.clk(clk), .d(d), .q(q));
endmodule
