module top #(parameter int K = 1)(input logic [1:0] a, output logic y);
  case (K)
    1: begin : g
      integer m [4];
      assign y = ^m[a];
    end
    default: begin : h
      assign y = 1'b0;
    end
  endcase
endmodule
