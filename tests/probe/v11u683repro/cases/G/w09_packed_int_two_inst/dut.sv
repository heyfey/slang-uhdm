package q;
  typedef struct packed { int A; int B; } u_t;
  localparam u_t D = '{A: 0, B: 3};
endpackage
module ch import q::*; #(parameter u_t pu = D) (input logic a, output logic [3:0] o);
  for (genvar k = 0; k < 4; k++) begin : gp
    if (k == pu.A || k == pu.B) begin : en
      assign o[k] = a;
    end else begin : dis
      assign o[k] = 1'b0;
    end
  end
endmodule
module top(input logic a, output logic [7:0] o);
  ch c0(.a(a), .o(o[3:0]));
  ch c1(.a(a), .o(o[7:4]));
endmodule
