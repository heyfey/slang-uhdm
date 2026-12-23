module top #(parameter bit [7:0] P = 8'hA5, parameter int S = 1)(output logic o, output logic p);
  if (1) begin : g
    assign o = P[2];
  end
  case (S)
    0: begin : k
      assign p = P[0];
    end
    default: begin : k
      assign p = P[7];
    end
  endcase
endmodule
