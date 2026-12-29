module top #(parameter int P = 1) (input logic clk, input logic i, output logic q);
  case (P)
    1: begin : g1
      (* keep *)
      logic a;
      always_ff @(posedge clk) a <= i;
      assign q = a;
    end
    default: begin : g2
      assign q = i;
    end
  endcase
endmodule
