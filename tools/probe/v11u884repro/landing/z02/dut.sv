// landing 884 z02: generate case and if arms with empty bodies, null statements and unnamed blocks
module dut #(parameter SEL = 1, parameter M = 0) (input a, output y, output z, output w);
  generate
    case (SEL)
      0: ;
      1: begin assign y = a; end
      2: begin end
      default: ;
    endcase
    case (M)
      0: ;
      default: begin : dflt wire q = a; end
    endcase
    if (M == 1) ;
    else begin assign z = ~a; end
    if (SEL == 1) begin end
    if (SEL == 1) begin assign w = a; end
  endgenerate
endmodule
