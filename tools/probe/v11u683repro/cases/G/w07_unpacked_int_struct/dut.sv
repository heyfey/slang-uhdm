package q;
  typedef struct { int A; int B; } u_t;
  localparam u_t D = '{A: 0, B: 3};
endpackage
module dut import q::*; #(parameter int N = 4, parameter u_t pu = D) (input logic a, output logic [3:0] o);
  for (genvar k = 0; k < N; k++) begin : gp
    if (k == pu.A || k == pu.B) begin : en
      assign o[k] = a;
    end else begin : dis
      assign o[k] = 1'b0;
    end
  end
endmodule
