module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module top #(parameter int M = 1) (input logic [3:0] a [3], input logic [7:0] b);
  case (M)
    1: begin : k
      localparam int L = 3;
      logic [7:0] v;
      sub u (.d((L+1)'(b)), .q(v));
    end
    default: begin : k2 end
  endcase
endmodule
