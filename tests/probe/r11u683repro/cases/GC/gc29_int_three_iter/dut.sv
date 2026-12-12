package p;
  typedef struct packed { integer a; integer b; } c_t;
  parameter c_t D = '{a: 0, b: 3};
endpackage
module dut import p::*; #(parameter c_t T = D) (input logic [2:0] x, output logic [2:0] y);
  for (genvar k = 0; k < 3; k++) begin : g
    if (k == T.b) begin : t
      assign y[k] = x[k];
    end else begin : f
      assign y[k] = 1'b0;
    end
  end
endmodule
