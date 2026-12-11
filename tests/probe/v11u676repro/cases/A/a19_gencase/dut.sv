module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  case (EN)
    1'b1: begin : g
      logic [7:0] v;
      always_comb begin
        v = '0;
        v[7] = x[0];
      end
      assign o = v;
    end
    default: begin : g2
      assign o = '0;
    end
  endcase
endmodule
