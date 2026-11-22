module top #(parameter logic [3:0] A = 4'h3)();
  case ({A, A}[2])
    1'b1: begin : g1 logic x; end
    default: begin : g0 logic y; end
  endcase
endmodule
