parameter int unsigned ZB = 2;
parameter int unsigned RB = 4;
module top #(parameter int K = 1) (input logic a, input logic [15:0] w, output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] v);
    return v;
  endfunction
  case (K)
    1: begin : g
      assign y = a ? w[ZB +: RB] : 4'h0;
    end
    default: begin : d
      assign y = 4'h0;
    end
  endcase
endmodule
