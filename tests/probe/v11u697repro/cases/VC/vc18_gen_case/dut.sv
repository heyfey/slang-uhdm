module m #(parameter int K = 1, parameter type T = logic [3:0]) (input logic c, output logic o);
  case (K)
    0: begin : gc
      assign o = 1'b0;
    end
    default: begin : gc
      T [1:0] v;
      always_ff @(posedge c) v <= '0;
      assign o = ^v;
    end
  endcase
endmodule
module top (input logic c, output logic o0, o1);
  m u0 (.c(c), .o(o0));
  m #(.K(0)) u1 (.c(c), .o(o1));
endmodule
