module top(input logic [3:0] d, output logic [3:0] o);
  let A = 1;
  always_comb begin
    case (A)
      1: o = d;
      default: o = ~d;
    endcase
  end
endmodule
