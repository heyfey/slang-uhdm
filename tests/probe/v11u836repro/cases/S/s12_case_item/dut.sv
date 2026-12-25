module top(input logic [1:0] s, output logic y);
  always_comb begin
    (* full_case *) case (s)
      2'd0: y = 1'b0;
      default: y = 1'b1;
    endcase
  end
endmodule
