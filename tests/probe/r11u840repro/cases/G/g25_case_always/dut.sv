module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  localparam int S = 1;
  case (S)
    1: begin : c
      localparam int K = 0;
      always_comb a[K] = $bits(a[K])'(1);
    end
    default: ;
  endcase
  always_comb a[1] = 0;
  assign o = a;
endmodule
