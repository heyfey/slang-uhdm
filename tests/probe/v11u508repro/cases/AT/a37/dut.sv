module top(input logic a, output logic y);
  localparam int W = 2;
  localparam int b = W + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  if (0) begin : g0
    assign y = a;
  end else begin : g1
    assign y = ~a;
  end
  e_t s;
endmodule
