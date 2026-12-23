typedef logic [7:0] by_t;
module top #(parameter int K = 1) (input logic [7:0] d, output logic [15:0] o);
  case (K)
    0: begin : c0 assign o = '0; end
    default: begin : c1
      by_t [1:0] be;
      assign be = {d, ~d};
      assign o = be;
    end
  endcase
endmodule
