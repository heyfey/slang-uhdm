module m #(parameter int K = 1) (input logic [3:0] x, output logic [3:0] y [2]);
  case (K)
    0: begin : gc
      assign y = '{x, x};
    end
    default: begin : gc
      wire [3:0] arr [2];
      assign arr = '{x, ~x};
      assign y = arr;
    end
  endcase
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2], output logic [3:0] z [2]);
  m u0 (.x(x), .y(y));
  m #(.K(0)) u1 (.x(x), .y(z));
endmodule
