module dut (input logic [7:0] a, input logic s, output logic [7:0] y);
  typedef union tagged packed { logic [7:0] A; logic [7:0] B; } u_t;
  u_t u;
  always_comb begin
    u = s ? tagged A a : tagged B (a + 8'd1);
    case (u) matches
      tagged A .x: y = x;
      tagged B .x: y = x ^ 8'hff;
    endcase
  end
endmodule
