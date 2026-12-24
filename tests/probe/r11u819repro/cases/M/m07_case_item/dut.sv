module top (input logic [31:0] i, output logic [31:0] o);
  always_comb begin
    case (i)
      4'd1 << 3: o = 1;
      default: o = 0;
    endcase
  end
endmodule
