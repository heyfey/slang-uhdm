// § genIfUnitParamBindTop580 — an if-generate inside a case-generate arm is compiled under the placeholder: does not bind
parameter int unsigned P = 1;
module top(output logic [3:0] o);
  case (1)
    1: begin : a
      if (P == 0) begin : x assign o = 0; end
      else begin : y assign o = 1; end
    end
  endcase
endmodule
