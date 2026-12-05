// § genIfUnitParamBindTop580 neighbour — a module-level CASE generate's selector is compiled under the module too: binds (already right)
parameter int unsigned P = 1;
module top(output logic [3:0] o);
  case (P)
    0: begin : a assign o = 0; end
    default: begin : b assign o = 1; end
  endcase
endmodule
