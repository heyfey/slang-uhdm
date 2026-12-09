module dut #(parameter P = 1) (input logic [1:0] a, output logic [1:0] x);
  case (P)
    1: begin : g
      always_comb begin
        automatic logic t;
        t = a[0];
        x[0] = t;
      end
    end
    default: begin : h
      assign x[0] = 1'b0;
    end
  endcase
  assign x[1] = a[1];
endmodule
