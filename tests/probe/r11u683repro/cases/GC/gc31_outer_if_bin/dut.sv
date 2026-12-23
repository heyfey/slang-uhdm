package p;
  typedef struct packed { integer a; integer b; } c_t;
  parameter c_t D = '{a: 0, b: 3};
endpackage
module dut import p::*; #(parameter c_t T = D) (input logic [3:0] x, output logic [3:0] y);
  if (1 == T.a) begin : t
    assign y = x;
  end else begin : f
    assign y = 0;
  end
endmodule
